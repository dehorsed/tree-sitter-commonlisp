/**
 * A practical reader-level grammar for Common Lisp source.
 * The grammar intentionally treats most implementation-specific reader
 * syntax as atoms while preserving the structure of lists and vectors.
 */
module.exports = grammar({
  name: 'commonlisp',

  extras: $ => [/[\s\uFEFF]+/, $.line_comment, $.block_comment],

  rules: {
    source_file: $ => repeat($._form),

    _form: $ => choice(
      $.list, $.vector, $.string, $.character, $.number, $.keyword,
      $.symbol, $.quote, $.function_quote, $.quasiquote, $.unquote,
      $.unquote_splicing, $.read_time_eval, $.dispatch_macro, $.radix_number,
      $.pathname_literal
    ),

    list: $ => seq('(', repeat($._form), optional($.dotted_pair), ')'),
    dotted_pair: $ => seq('.', $._form),
    vector: $ => seq('#(', repeat($._form), ')'),

    quote: $ => seq("'", $._form),
    function_quote: $ => seq('#\'', $._form),
    quasiquote: $ => seq('`', $._form),
    unquote_splicing: $ => seq(',@', $._form),
    unquote: $ => seq(',', $._form),
    read_time_eval: $ => seq('#.', $._form),

    dispatch_macro: $ => choice(
      seq('#+', $._form), seq('#-', $._form), seq('#:', $.symbol),
      seq('#*', /[01*]*/),
      seq('#', /[0-9]+/, choice('r', 'R'), /[A-Za-z0-9]+/),
      seq('#', /[0-9]+/, choice('A', 'a', '=', '#'), $._form),
      seq('#', choice('A', 'a', 'C', 'c', 'S', 's', 'P', 'p'), $._form),
      seq('#', choice('(', '[', '{'), repeat($._form), choice(')', ']', '}'))
    ),

    radix_number: $ => token(seq('#', /[bBoOxX]/, /[+-]?[A-Za-z0-9]+/)),
    pathname_literal: $ => seq(choice('#P', '#p'), $.string),
    keyword: $ => token(prec(2, /:[^\s()\[\]{}'`,;"\\|#]+/)),
    symbol: $ => choice($.escaped_symbol, $._symbol_text),
    escaped_symbol: $ => token(seq('|', repeat(choice(/[^|\\]/, /\\./)), '|')),
    _symbol_text: $ => token(prec(-1, /[^\s()\[\]{}'`,;"\\|#]+/)),

    number: $ => token(prec(2, choice(
      /[+-]?[0-9]+\/[+-]?[0-9]+/,
      /[+-]?(?:[0-9]+\.[0-9]*|\.[0-9]+)(?:[eEsSfFdDlL][+-]?[0-9]+)?/,
      /[+-]?[0-9]+(?:[eEsSfFdDlL][+-]?[0-9]+)/,
      /[+-]?[0-9]+/
    ))),
    string: $ => seq('"', repeat(choice($.string_content, $.escape_sequence)), '"'),
    string_content: $ => token.immediate(/[^"\\\n]+/),
    escape_sequence: $ => token.immediate(/\\./),
    character: $ => token(seq('#\\', choice(/[^\s()]+/, /[\s]/))),

    line_comment: $ => token(seq(';', /[^\n]*/)),
    block_comment: $ => seq('#|', repeat(choice(
      /[^|#]+/, /\|[^#]/, /#[^|]/, $.block_comment
    )), '|#'),
  }
});
