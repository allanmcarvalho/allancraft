require 'minitest/autorun'
require 'fileutils'
require 'open3'
require 'rbconfig'
require 'tmpdir'

class SkillInstallationTest < Minitest::Test
  INSTALLER = File.expand_path('skills.rb', __dir__)
  GUIDELINE = File.expand_path('../resources/boost/guidelines/core.blade.php', __dir__)

  def setup
    @project = Dir.mktmpdir('allancraft-install-')
  end

  def teardown
    FileUtils.remove_entry(@project)
  end

  def install(*options)
    Open3.capture2e(RbConfig.ruby, INSTALLER, 'install', '--project', @project, *options)
  end

  def test_project_activation_preserves_instructions_and_is_idempotent
    agents = File.join(@project, 'AGENTS.md')
    claude = File.join(@project, 'CLAUDE.md')
    File.write(agents, "# Existing project rules\nKeep these rules.\n")
    File.write(claude, "# Claude rules\nKeep these too.\n")

    output, status = install
    assert status.success?, output
    guideline = File.read(GUIDELINE).strip
    assert_includes File.read(agents), guideline
    assert_includes File.read(claude), guideline
    assert File.read(agents).start_with?("# Existing project rules\nKeep these rules.\n")
    assert File.read(claude).start_with?("# Claude rules\nKeep these too.\n")

    before = [File.read(agents), File.read(claude)]
    output, status = install
    assert status.success?, output
    assert_equal before, [File.read(agents), File.read(claude)]
    %w[.agents .claude].each do |client|
      assert File.file?(File.join(@project, client, 'skills', 'allancraft', 'SKILL.md'))
    end
  end

  def test_claude_import_of_agents_does_not_duplicate_guideline
    claude = File.join(@project, 'CLAUDE.md')
    File.write(claude, "@AGENTS.md\n")

    output, status = install
    assert status.success?, output
    assert_equal "@AGENTS.md\n", File.read(claude)
    assert_includes File.read(File.join(@project, 'AGENTS.md')), File.read(GUIDELINE).strip
  end

  def test_active_codex_override_and_claude_instructions_receive_guideline
    agents = File.join(@project, 'AGENTS.md')
    override = File.join(@project, 'AGENTS.override.md')
    claude = File.join(@project, 'CLAUDE.md')
    File.write(agents, "Original project instructions\n")
    File.write(override, "Codex override\n")
    File.write(claude, "@AGENTS.md\n")

    output, status = install
    assert status.success?, output
    assert_equal "Original project instructions\n", File.read(agents)
    assert_includes File.read(override), File.read(GUIDELINE).strip
    assert_includes File.read(claude), File.read(GUIDELINE).strip
  end

  def test_managed_guideline_is_updated_without_duplicating_boost_guideline
    agents = File.join(@project, 'AGENTS.md')
    claude = File.join(@project, 'CLAUDE.md')
    guideline = File.read(GUIDELINE).strip
    File.write(agents, "Before\n<!-- allancraft-activation:start -->\nOld version\n<!-- allancraft-activation:end -->\nAfter\n")
    existing_claude = "<laravel-boost-guidelines>\n#{guideline}\n</laravel-boost-guidelines>\n"
    File.write(claude, existing_claude)

    output, status = install
    assert status.success?, output
    assert_equal "Before\n<!-- allancraft-activation:start -->\n#{guideline}\n<!-- allancraft-activation:end -->\nAfter\n", File.read(agents)
    assert_equal existing_claude, File.read(claude)
  end

  def test_existing_external_skill_can_be_preserved_explicitly
    external = File.join(@project, '.agents', 'skills', 'tdd')
    FileUtils.mkdir_p(external)
    File.write(File.join(external, 'SKILL.md'), "Existing external skill\n")

    _, status = install
    refute status.success?
    refute File.exist?(File.join(@project, 'AGENTS.md'))

    output, status = install('--skip-existing-external')
    assert status.success?, output
    assert_equal "Existing external skill\n", File.read(File.join(external, 'SKILL.md'))
    assert File.file?(File.join(@project, '.agents', 'skills', 'allancraft', 'SKILL.md'))
    assert_includes output, external
  end

  def test_existing_allancraft_skill_is_never_overwritten
    own = File.join(@project, '.agents', 'skills', 'allancraft')
    FileUtils.mkdir_p(own)
    File.write(File.join(own, 'SKILL.md'), "Existing own skill\n")

    _, status = install('--skip-existing-external')
    refute status.success?
    assert_equal "Existing own skill\n", File.read(File.join(own, 'SKILL.md'))
    refute File.exist?(File.join(@project, 'AGENTS.md'))
  end
end
