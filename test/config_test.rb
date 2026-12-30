require "test_helper"

class ConfigTest < ActiveSupport::TestCase

  # commonmarker 3 silently ignores unknown option keys, so guard against typos
  # and options removed upstream
  def test_all_keys_known_to_commonmarker
    defaults = Commonmarker::Config::OPTIONS
    assert_empty MarkdownViews.extensions.keys     - defaults[:extension].keys
    assert_empty MarkdownViews.parsing_opts.keys   - defaults[:parse].keys
    assert_empty MarkdownViews.rendering_opts.keys - defaults[:render].keys
    assert_empty MarkdownViews.plugins.keys        - Commonmarker::Config::PLUGINS.keys
  end

  def test_commonmarker_accepts_config
    assert_kind_of Commonmarker, MarkdownViews::Renderer.commonmarker
  end

  def test_extensions
    expected = {
      strikethrough:         true,
      table:                 true,
      autolink:              true,
      tasklist:              false,
      header_ids:            nil,
      shortcodes:            false,
      cjk_friendly_emphasis: true,
    }
    assert_equal expected, MarkdownViews.extensions.slice(*expected.keys)
    others = MarkdownViews.extensions.except(*expected.keys)
    assert_equal others, Commonmarker::Config::OPTIONS[:extension].slice(*others.keys)
  end

  def test_parsing_opts
    expected = {
      smart:             true,
      max_nesting_depth: 1000,
    }
    assert_equal expected, MarkdownViews.parsing_opts.slice(*expected.keys)
    others = MarkdownViews.parsing_opts.except(:smart)
    assert_equal others, Commonmarker::Config::OPTIONS[:parse].slice(*others.keys)
  end

  def test_plugins
    expected = {
      syntax_highlighter: nil
    }
    assert_equal expected, MarkdownViews.plugins
  end

  def test_rendering_opts
    expected = {
      hardbreaks:         true,
      github_pre_lang:    true,
      unsafe:             true,
      escaped_char_spans: false,
      alert_style:        :specific,
    }
    assert_equal expected, MarkdownViews.rendering_opts.slice(*expected.keys)
    others = MarkdownViews.rendering_opts.except(:hardbreaks, :github_pre_lang, :unsafe)
    assert_equal others, Commonmarker::Config::OPTIONS[:render].slice(*others.keys)
  end

end
