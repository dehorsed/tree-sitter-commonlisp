("(" @punctuation.bracket)
(")" @punctuation.bracket)
("#(" @punctuation.bracket)
(dotted_pair "." @punctuation.delimiter)

"'" @punctuation.special
"#'" @punctuation.special
"`" @punctuation.special
"," @punctuation.special
",@" @punctuation.special
"#." @punctuation.special

(string) @string
(string_content) @string
(escape_sequence) @string.escape
(character) @constant.character
(number) @number
(radix_number) @number
(keyword) @constant
(escaped_symbol) @variable
(symbol) @variable
(line_comment) @comment
(block_comment) @comment

; Function names are the first symbol in a call form. Keep special forms in
; the keyword category below instead of painting them as ordinary functions.
((list . (symbol) @function)
 (#not-match? @function "^(quote|function|if|when|unless|cond|case|ecase|typecase|and|or|not|progn|prog1|prog2|let|let\\*|lambda|labels|flet|block|return-from|catch|throw|tagbody|go|loop|do|dolist|dotimes|setq|setf|psetq|multiple-value-bind|handler-case|restart-case|with-open-file|with-slots|in-package|use-package|defpackage|defun|defmacro|defvar|defparameter|defconstant|defclass|defstruct|defmethod|defgeneric|define-condition)$"))

; Names introduced by function and macro definitions.
((list . (symbol) @_definition . (symbol) @function)
 (#match? @_definition "^(defun|defmacro|defmethod|defgeneric)$"))

; Function parameters from lambda lists.
((list . (symbol) @_definition . (symbol) @_name . (list (symbol) @variable.parameter))
 (#match? @_definition "^(defun|defmacro|defmethod|defgeneric)$"))
((list . (symbol) @_lambda . (list (symbol) @variable.parameter))
 (#eq? @_lambda "lambda"))
((list . (symbol) @_scope
       . (list (list . (symbol) @function . (list (symbol) @variable.parameter))))
 (#match? @_scope "^(labels|flet)$"))

; Lexical bindings.
((list . (symbol) @_binding . (list (list . (symbol) @variable.parameter)))
 (#match? @_binding "^(let|let\\*)$"))
((list . (symbol) @_binding . (list . (symbol) @variable.parameter))
 (#match? @_binding "^(dolist|dotimes|with-open-file|multiple-value-bind)$"))
((list (symbol) @_loop (symbol) @_for (symbol) @variable.parameter)
 (#eq? @_loop "loop")
 (#eq? @_for "for"))
((list . (symbol) @_binding . (list (symbol) @variable.parameter))
 (#eq? @_binding "destructuring-bind"))

; DEF forms identify special variables and constants at their declaration.
((list . (symbol) @_definition . (symbol) @variable.special)
 (#match? @_definition "^(defvar|defparameter)$"))
((list . (symbol) @_definition . (symbol) @constant)
 (#eq? @_definition "defconstant"))

((symbol) @keyword
 (#match? @keyword "^(defun|defmacro|defvar|defparameter|defconstant|defclass|defstruct|defmethod|defgeneric|lambda|let|let\\*|labels|flet|block|return-from|catch|throw|tagbody|go|if|when|unless|cond|case|ecase|typecase|loop|do|dolist|dotimes|progn|prog1|prog2|setq|setf|psetq|multiple-value-bind|handler-case|restart-case|with-open-file|with-slots|in-package|use-package|defpackage)$"))

((symbol) @constant.builtin
 (#match? @constant.builtin "^(nil|t)$"))

((symbol) @variable.special
 (#match? @variable.special "^\\*[^*]+\\*$"))
