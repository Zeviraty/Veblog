module vandoc

struct Flag {
	name string @[required]
	require_arg bool @[required]
	arg string
}

struct ArgFlag {
	flag Flag @[required]
	has_arg bool @[required]
	arg string
}

pub fn flag(flag Flag, arg ?string) !ArgFlag {
	if arg != none{
		return ArgFlag {
			flag: flag,
			has_arg: true,
			arg: arg
		}
	} else {
		if flag.require_arg {
			return error("Flag ${flag.name} requires an argument: ${flag.arg}")
		}
		return ArgFlag {
			flag:flag,
			has_arg: false
		}
	}
}

pub const flag_output = Flag {
    name: "output"
	require_arg: true
	arg: "=FILE"
}
pub const flag_data_dir = Flag {
    name: "data-dir"
	require_arg: true
	arg: "=DIRECTORY"
}
pub const flag_metadata = Flag {
    name: "metadata"
	require_arg: true
	arg: "=KEY[:VALUE]"
}
pub const flag_metadata_file = Flag {
    name: "metadata-file"
	require_arg: true
	arg: "=FILE"
}
pub const flag_defaults = Flag {
    name: "defaults"
	require_arg: true
	arg: "=FILE"
}
pub const flag_file_scope = Flag {
    name: "file-scope"
	require_arg: false
}
pub const flag_sandbox = Flag {
    name: "sandbox"
	require_arg: false
}
pub const flag_standalone = Flag {
    name: "standalone"
	require_arg: false
}
pub const flag_template = Flag {
    name: "template"
	require_arg: true
	arg: "=FILE"
}
pub const flag_variable = Flag {
    name: "variable"
	require_arg: true
	arg: "=KEY[:VALUE]"
}
pub const flag_variable_json = Flag {
    name: "variable-json"
	require_arg: true
	arg: "=KEY[:JSON]"
}
pub const flag_wrap = Flag {
    name: "wrap"
	require_arg: true
	arg: "=auto|none|preserve"
}
pub const flag_ascii = Flag {
    name: "ascii"
	require_arg: false
}
pub const flag_toc = Flag {
    name: "toc"
	require_arg: false
}
pub const flag_toc_depth = Flag {
    name: "toc-depth"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_lof = Flag {
    name: "lof"
	require_arg: false
}
pub const flag_lot = Flag {
    name: "lot"
	require_arg: false
}
pub const flag_number_sections = Flag {
    name: "number-sections"
	require_arg: false
}
pub const flag_number_offset = Flag {
    name: "number-offset"
	require_arg: true
	arg: "=NUMBERS"
}
pub const flag_top_level_division = Flag {
    name: "top-level-division"
	require_arg: true
	arg: "=section|chapter|part"
}
pub const flag_extract_media = Flag {
    name: "extract-media"
	require_arg: true
	arg: "=PATH"
}
pub const flag_resource_path = Flag {
    name: "resource-path"
	require_arg: true
	arg: "=SEARCHPATH"
}
pub const flag_include_in_header = Flag {
    name: "include-in-header"
	require_arg: true
	arg: "=FILE"
}
pub const flag_include_before_body = Flag {
    name: "include-before-body"
	require_arg: true
	arg: "=FILE"
}
pub const flag_include_after_body = Flag {
    name: "include-after-body"
	require_arg: true
	arg: "=FILE"
}
pub const flag_no_highlight = Flag {
    name: "no-highlight"
	require_arg: false
}
pub const flag_highlight_style = Flag {
    name: "highlight-style"
	require_arg: true
	arg: "=STYLE|FILE"
}
pub const flag_syntax_definition = Flag {
    name: "syntax-definition"
	require_arg: true
	arg: "=FILE"
}
pub const flag_syntax_highlighting = Flag {
    name: "syntax-highlighting"
	require_arg: true
	arg: "=none|default|idiomatic|<stylename>|<themepath>"
}
pub const flag_dpi = Flag {
    name: "dpi"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_eol = Flag {
    name: "eol"
	require_arg: true
	arg: "=crlf|lf|native"
}
pub const flag_columns = Flag {
    name: "columns"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_preserve_tabs = Flag {
    name: "preserve-tabs"
	require_arg: false
}
pub const flag_tab_stop = Flag {
    name: "tab-stop"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_pdf_engine = Flag {
    name: "pdf-engine"
	require_arg: true
	arg: "=PROGRAM"
}
pub const flag_pdf_engine_opt = Flag {
    name: "pdf-engine-opt"
	require_arg: true
	arg: "=STRING"
}
pub const flag_reference_doc = Flag {
    name: "reference-doc"
	require_arg: true
	arg: "=FILE"
}
pub const flag_self_contained = Flag {
    name: "self-contained"
	require_arg: false
}
pub const flag_embed_resources = Flag {
    name: "embed-resources"
	require_arg: false
}
pub const flag_link_images = Flag {
    name: "link-images"
	require_arg: false
}
pub const flag_request_header = Flag {
    name: "request-header"
	require_arg: true
	arg: "=NAME:VALUE"
}
pub const flag_no_check_certificate = Flag {
    name: "no-check-certificate"
	require_arg: false
}
pub const flag_abbreviations = Flag {
    name: "abbreviations"
	require_arg: true
	arg: "=FILE"
}
pub const flag_indented_code_classes = Flag {
    name: "indented-code-classes"
	require_arg: true
	arg: "=STRING"
}
pub const flag_default_image_extension = Flag {
    name: "default-image-extension"
	require_arg: true
	arg: "=extension"
}
pub const flag_filter = Flag {
    name: "filter"
	require_arg: true
	arg: "=PROGRAM"
}
pub const flag_lua_filter = Flag {
    name: "lua-filter"
	require_arg: true
	arg: "=SCRIPTPATH"
}
pub const flag_shift_heading_level_by = Flag {
    name: "shift-heading-level-by"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_base_header_level = Flag {
    name: "base-header-level"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_track_changes = Flag {
    name: "track-changes"
	require_arg: true
	arg: "=accept|reject|all"
}
pub const flag_strip_comments = Flag {
    name: "strip-comments"
	require_arg: false
}
pub const flag_reference_links = Flag {
    name: "reference-links"
	require_arg: false
}
pub const flag_reference_location = Flag {
    name: "reference-location"
	require_arg: true
	arg: "=block|section|document"
}
pub const flag_figure_caption_position = Flag {
    name: "figure-caption-position"
	require_arg: true
	arg: "=above|below"
}
pub const flag_table_caption_position = Flag {
    name: "table-caption-position"
	require_arg: true
	arg: "=above|below"
}
pub const flag_markdown_headings = Flag {
    name: "markdown-headings"
	require_arg: true
	arg: "=setext|atx"
}
pub const flag_list_tables = Flag {
    name: "list-tables"
	require_arg: false
}
pub const flag_listings = Flag {
    name: "listings"
	require_arg: false
}
pub const flag_incremental = Flag {
    name: "incremental"
	require_arg: false
}
pub const flag_slide_level = Flag {
    name: "slide-level"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_section_divs = Flag {
    name: "section-divs"
	require_arg: false
}
pub const flag_html_q_tags = Flag {
    name: "html-q-tags"
	require_arg: false
}
pub const flag_email_obfuscation = Flag {
    name: "email-obfuscation"
	require_arg: true
	arg: "=none|javascript|references"
}
pub const flag_id_prefix = Flag {
    name: "id-prefix"
	require_arg: true
	arg: "=STRING"
}
pub const flag_title_prefix = Flag {
    name: "title-prefix"
	require_arg: true
	arg: "=STRING"
}
pub const flag_css = Flag {
    name: "css"
	require_arg: true
	arg: "=URL"
}
pub const flag_epub_subdirectory = Flag {
    name: "epub-subdirectory"
	require_arg: true
	arg: "=DIRNAME"
}
pub const flag_epub_cover_image = Flag {
    name: "epub-cover-image"
	require_arg: true
	arg: "=FILE"
}
pub const flag_epub_title_page = Flag {
    name: "epub-title-page"
	require_arg: false
}
pub const flag_epub_metadata = Flag {
    name: "epub-metadata"
	require_arg: true
	arg: "=FILE"
}
pub const flag_epub_embed_font = Flag {
    name: "epub-embed-font"
	require_arg: true
	arg: "=FILE"
}
pub const flag_split_level = Flag {
    name: "split-level"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_chunk_template = Flag {
    name: "chunk-template"
	require_arg: true
	arg: "=PATHTEMPLATE"
}
pub const flag_epub_chapter_level = Flag {
    name: "epub-chapter-level"
	require_arg: true
	arg: "=NUMBER"
}
pub const flag_ipynb_output = Flag {
    name: "ipynb-output"
	require_arg: true
	arg: "=all|none|best"
}
pub const flag_citeproc = Flag {
    name: "citeproc"
	require_arg: false
}
pub const flag_bibliography = Flag {
    name: "bibliography"
	require_arg: true
	arg: "=FILE"
}
pub const flag_csl = Flag {
    name: "csl"
	require_arg: true
	arg: "=FILE"
}
pub const flag_citation_abbreviations = Flag {
    name: "citation-abbreviations"
	require_arg: true
	arg: "=FILE"
}
pub const flag_natbib = Flag {
    name: "natbib"
	require_arg: false
}
pub const flag_biblatex = Flag {
    name: "biblatex"
	require_arg: false
}
pub const flag_mathml = Flag {
    name: "mathml"
	require_arg: false
}
pub const flag_webtex = Flag {
    name: "webtex"
	require_arg: true
	arg: "[=URL]"
}
pub const flag_mathjax = Flag {
    name: "mathjax"
	require_arg: true
	arg: "[=URL]"
}
pub const flag_katex = Flag {
    name: "katex"
	require_arg: true
	arg: "[=URL]"
}
pub const flag_gladtex = Flag {
    name: "gladtex"
	require_arg: false
}
pub const flag_trace = Flag {
    name: "trace"
	require_arg: false
}
pub const flag_dump_args = Flag {
    name: "dump-args"
	require_arg: false
}
pub const flag_ignore_args = Flag {
    name: "ignore-args"
	require_arg: false
}
pub const flag_fail_if_warnings = Flag {
    name: "fail-if-warnings"
	require_arg: false
}
