require 'fileutils'
require 'open3'
require 'pathname'
require 'tmpdir'
require 'yaml'

ROOT = File.expand_path('..', __dir__)
SKILLS = File.join(ROOT, 'resources', 'boost', 'skills')

def skill_paths
  Dir.glob(File.join(SKILLS, '*')).select { |path| File.directory?(path) }.sort
end

def upstream_sources
  YAML.safe_load(File.read(File.join(ROOT, 'upstream', 'skills.yml'))).fetch('skills').map do |path|
    source = File.expand_path(path, ROOT)
    abort "Caminho externo inválido: #{path}" unless source.start_with?(File.join(ROOT, 'upstream') + '/')
    abort "Skill externa ausente: #{path}. Execute git submodule update --init --recursive." unless File.file?(File.join(source, 'SKILL.md'))

    source
  end
end

def git_output(*arguments)
  output, status = Open3.capture2('git', *arguments)
  abort "Falha ao consultar Git: #{arguments.join(' ')}" unless status.success?

  output.strip
end

def build_import(source, staging)
  upstream_root = git_output('-C', source, 'rev-parse', '--show-toplevel')
  relative_root = Pathname.new(upstream_root).relative_path_from(Pathname.new(ROOT)).to_s
  name = File.basename(source)
  path = Pathname.new(source).relative_path_from(Pathname.new(ROOT)).to_s
  url = git_output('config', '--file', File.join(ROOT, '.gitmodules'), '--get', "submodule.#{relative_root}.url")
  revision = git_output('-C', upstream_root, 'rev-parse', 'HEAD')

  destination = File.join(staging, name)
  FileUtils.cp_r(source, destination)
  license = [source, upstream_root].product(['LICENSE', 'LICENSE.md', 'LICENSE.txt'])
    .map { |directory, filename| File.join(directory, filename) }
    .find { |file| File.file?(file) }
  abort "Licença ausente na skill ou no repositório externo: #{source}" unless license
  FileUtils.cp(license, File.join(destination, 'LICENSE.upstream'))
  File.write(File.join(destination, 'UPSTREAM.yml'), {
    'repository' => url,
    'revision' => revision,
    'path' => path
  }.to_yaml)
  destination
end

def tree_files(directory)
  Dir.glob('**/*', File::FNM_DOTMATCH, base: directory).select { |path| File.file?(File.join(directory, path)) }.sort
end

def sync_upstream(check: false)
  sources = upstream_sources
  names = sources.map { |source| File.basename(source) }
  abort 'Há skills externas com nomes duplicados.' unless names.uniq == names

  orphaned = skill_paths.select do |path|
    File.file?(File.join(path, 'UPSTREAM.yml')) && !names.include?(File.basename(path))
  end
  abort "Imports sem origem registrada: #{orphaned.join(', ')}" unless orphaned.empty?

  Dir.mktmpdir('.allancraft-sync-', ROOT) do |staging|
    sources.each do |source|
      generated = build_import(source, staging)
      destination = File.join(SKILLS, File.basename(source))
      paths = tree_files(generated)
      unchanged = File.directory?(destination) && paths == tree_files(destination) &&
        paths.all? { |path| FileUtils.compare_file(File.join(generated, path), File.join(destination, path)) }
      next if unchanged

      abort "Import desatualizado: #{destination}. Execute ruby scripts/skills.rb sync." if check
      backup = nil
      if File.exist?(destination)
        marker = File.join(destination, 'UPSTREAM.yml')
        abort "Uma skill própria ocupa #{destination}." unless File.file?(marker)
        expected = YAML.safe_load(File.read(File.join(generated, 'UPSTREAM.yml'))).fetch('path')
        abort "Origem diferente em #{destination}." unless YAML.safe_load(File.read(marker)).fetch('path') == expected

        backup = File.join(staging, "#{File.basename(destination)}.previous")
        File.rename(destination, backup)
      end
      begin
        File.rename(generated, destination)
      rescue SystemCallError
        File.rename(backup, destination) if backup && File.exist?(backup)
        raise
      end
      puts "Import atualizado: #{destination}"
    end
  end
end

def validate_skills(paths)
  names = paths.map { |path| File.basename(path) }
  abort 'Há nomes de skill duplicados.' unless names.uniq == names

  paths.each do |directory|
    file = File.join(directory, 'SKILL.md')
    abort "Skill ausente: #{file}. Execute git submodule update --init --recursive." unless File.file?(file)

    content = File.read(file)
    frontmatter = content.match(/\A---\r?\n(.*?)\r?\n---(?:\r?\n|\z)/m)
    abort "Frontmatter ausente: #{file}" unless frontmatter

    metadata = YAML.safe_load(frontmatter[1])
    name = metadata.fetch('name')
    description = metadata.fetch('description')
    unless name == File.basename(directory) && name.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/) && name.length <= 64
      abort "Nome de skill inválido: #{file}"
    end
    unless description.is_a?(String) && !description.strip.empty? && description.length <= 1024
      abort "Descrição de skill inválida: #{file}"
    end

    unless File.file?(File.join(directory, 'UPSTREAM.yml'))
      content.scan(/`(allancraft(?:-[a-z0-9]+)*)`/).flatten.uniq.each do |reference|
        abort "Skill referenciada ausente: #{reference} em #{file}" unless names.include?(reference)
      end
    end

    references = content.scan(/\]\((references\/[^)#\s]+)(?:#[^)]*)?\)/).flatten
    references += content.scan(/`(references\/[^`\s]+\.md)`/).flatten
    references.uniq.each do |reference|
      abort "Referência ausente: #{reference} em #{file}" unless File.file?(File.join(directory, reference))
    end
  end

  puts "Skills válidas: #{names.join(', ')}"
end

def install_skills(paths, target)
  destinations = ['.agents', '.claude'].map { |client| File.join(target, client, 'skills') }
  links = destinations.flat_map do |directory|
    paths.map { |source| [source, File.join(directory, File.basename(source))] }
  end

  conflicts = links.select do |source, destination|
    next false unless File.exist?(destination) || File.symlink?(destination)

    !File.symlink?(destination) || !File.exist?(destination) || File.realpath(destination) != File.realpath(source)
  end
  unless conflicts.empty?
    conflicts.each { |_, destination| warn "Destino já ocupado: #{destination}" }
    abort 'Instalação interrompida. Resolva os conflitos preservando as skills existentes.'
  end

  destinations.each { |directory| FileUtils.mkdir_p(directory) }
  links.each do |source, destination|
    next if File.symlink?(destination)

    File.symlink(source, destination)
    puts "Instalada: #{destination}"
  end
  puts 'Codex e Claude Code apontam para os arquivos do AllanCraft.'
end

case ARGV
when ['sync']
  sync_upstream
  validate_skills(skill_paths)
when ['validate']
  sync_upstream(check: true)
  validate_skills(skill_paths)
when ['install'], ['install', '--global']
  sync_upstream(check: true)
  validate_skills(skill_paths)
  install_skills(skill_paths, Dir.home)
else
  if ARGV.length == 3 && ARGV[0, 2] == ['install', '--project']
    target = File.expand_path(ARGV[2])
    abort "Projeto ausente: #{target}" unless File.directory?(target)
    sync_upstream(check: true)
    validate_skills(skill_paths)
    install_skills(skill_paths, target)
  else
    abort 'Uso: ruby scripts/skills.rb sync | validate | install [--global | --project DIRETÓRIO]'
  end
end
