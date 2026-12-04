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

((symbol) @keyword
 (#match? @keyword "^(defun|defmacro|defvar|defparameter|defconstant|defclass|defstruct|defmethod|defgeneric|lambda|let|let\\*|labels|flet|block|return-from|catch|throw|tagbody|go|if|when|unless|cond|case|ecase|typecase|loop|do|dolist|dotimes|progn|prog1|prog2|setq|setf|psetq|multiple-value-bind|handler-case|restart-case|with-open-file|with-slots|in-package|use-package|defpackage)$"))

((symbol) @constant.builtin
 (#match? @constant.builtin "^(nil|t)$"))
