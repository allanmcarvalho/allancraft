require 'fileutils'
require 'open3'
require 'pathname'
require 'tmpdir'
require 'yaml'

ROOT = File.expand_path('..', __dir__)
SKILLS = File.join(ROOT, 'resources', 'boost', 'skills')
GUIDELINE = File.join(ROOT, 'resources', 'boost', 'guidelines', 'core.blade.php')
ACTIVATION_START = '<!-- allancraft-activation:start -->'
ACTIVATION_END = '<!-- allancraft-activation:end -->'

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

  router = File.read(File.join(SKILLS, 'allancraft', 'SKILL.md'))
  sectors = names.grep(/\Aallancraft-/).sort
  routed = router.lines.grep(/^\|/).flat_map { |line| line.scan(/`(allancraft-[a-z0-9-]+)`/).flatten }.uniq.sort
  abort "Setores ausentes no roteador: #{(sectors - routed).join(', ')}" unless (sectors - routed).empty?
  abort 'Instrução de ativação do AllanCraft ausente.' unless File.file?(GUIDELINE) && File.read(GUIDELINE).include?('`allancraft`')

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

def activation_content(path)
  content = File.exist?(path) ? File.read(path) : ''
  guideline = File.read(GUIDELINE).strip
  block = "#{ACTIVATION_START}\n#{guideline}\n#{ACTIVATION_END}"
  if content.include?(ACTIVATION_START) || content.include?(ACTIVATION_END)
    pattern = /#{Regexp.escape(ACTIVATION_START)}.*?#{Regexp.escape(ACTIVATION_END)}/m
    abort "Bloco de ativação inválido: #{path}" unless content.scan(pattern).size == 1 &&
      content.scan(ACTIVATION_START).size == 1 && content.scan(ACTIVATION_END).size == 1

    return content.sub(pattern) { block }
  end
  return content if content.include?(guideline)

  separator = content.empty? ? '' : content.end_with?("\n") ? "\n" : "\n\n"
  "#{content}#{separator}#{block}\n"
end

def activation_files(target, global:)
  codex_home = ENV['CODEX_HOME']
  codex_directory = global ? File.expand_path(codex_home.to_s.empty? ? File.join(target, '.codex') : codex_home) : target
  override = File.join(codex_directory, 'AGENTS.override.md')
  agents = File.file?(override) && File.size(override).positive? ? override : File.join(codex_directory, 'AGENTS.md')
  claude = global ? File.join(target, '.claude', 'CLAUDE.md') : File.join(target, 'CLAUDE.md')
  files = { agents => activation_content(agents) }

  if !global && File.basename(agents) == 'AGENTS.md'
    if File.file?(claude) && File.file?(agents) && File.identical?(claude, agents)
      return files
    end
    if File.file?(claude) && File.read(claude).lines.any? { |line| ['@AGENTS.md', '@./AGENTS.md'].include?(line.strip) }
      return files
    end
    unless File.exist?(claude) || File.symlink?(claude)
      return files.merge(claude => "@AGENTS.md\n")
    end
  end

  files.merge(claude => activation_content(claude))
end

def install_skills(paths, target, global: false, skip_existing_external: false)
  destinations = ['.agents', '.claude'].map { |client| File.join(target, client, 'skills') }
  links = destinations.flat_map do |directory|
    paths.map { |source| [source, File.join(directory, File.basename(source))] }
  end

  conflicts = links.select do |source, destination|
    next false unless File.exist?(destination) || File.symlink?(destination)

    !File.symlink?(destination) || !File.exist?(destination) || File.realpath(destination) != File.realpath(source)
  end
  if skip_existing_external
    preserved, conflicts = conflicts.partition { |source, _| File.file?(File.join(source, 'UPSTREAM.yml')) }
    preserved.each do |source, destination|
      warn "Skill externa existente preservada: #{destination}. Cópia versionada em #{source}."
    end
    links -= preserved
  end
  unless conflicts.empty?
    conflicts.each { |_, destination| warn "Destino já ocupado: #{destination}" }
    abort 'Instalação interrompida. Para preservar apenas skills externas existentes, use --skip-existing-external.'
  end

  instructions = activation_files(target, global: global)
  destinations.each { |directory| FileUtils.mkdir_p(directory) }
  links.each do |source, destination|
    next if File.symlink?(destination)

    File.symlink(source, destination)
    puts "Instalada: #{destination}"
  end
  instructions.each do |path, content|
    next if File.file?(path) && File.read(path) == content

    FileUtils.mkdir_p(File.dirname(path))
    File.write(path, content)
    puts "Ativação configurada: #{path}"
  end
  puts 'Skills e instruções de ativação configuradas para Codex e Claude Code.'
end

case ARGV
when ['sync']
  sync_upstream
  validate_skills(skill_paths)
when ['validate']
  sync_upstream(check: true)
  validate_skills(skill_paths)
else
  usage = 'Uso: ruby scripts/skills.rb sync | validate | install [--global | --project DIRETÓRIO] [--skip-existing-external]'
  abort usage unless ARGV.first == 'install'
  options = ARGV.drop(1)
  skip_existing_external = !!options.delete('--skip-existing-external')
  global = options.empty? || options == ['--global']
  abort usage unless global || (options.length == 2 && options.first == '--project')

  target = global ? Dir.home : File.expand_path(options.last)
  abort "Projeto ausente: #{target}" unless File.directory?(target)
  sync_upstream(check: true)
  validate_skills(skill_paths)
  install_skills(skill_paths, target, global: global, skip_existing_external: skip_existing_external)
end
