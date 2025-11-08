
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { trim } = dependency 'prelude.String'
    { punctuation-chars: { backslash } } = dependency 'value.string.Ascii'
    { string-remove-segment, string-replace-segment, string-as-segments } = dependency 'value.string.Segment'
    { value-or-error } = dependency 'prelude.error.Value'

    { argtype, contextualized } = create-error-context 'value.string.Whitespace'

    trim-space = (string) -> argtype '<String>' {string} |> trim

    #

    whitespace = "#{backslash}s+"

    at-start = caret = '^'
    at-end = dollar-sign = '$'

    leading-whitespace = "#at-start#whitespace"
    trailing-whitespace = "#whitespace#at-end"

    trim-whitespace = (string) ->

      { value: trimmed-string, error } = value-or-error -> string `string-remove-segment` [ "#leading-whitespace|#trailing-whitespace", yes ]
      throw contextualized error unless error is void ; trimmed-string

    #

    is-empty-string = (string) -> (trim-whitespace string) is ''

    #

    whitespace-as-separator = (string, separator = '_') -> string `string-replace-segment` [ whitespace, yes ]

    string-as-words = (string) ->

      { value: words, error } = value-or-error -> string |> trim-whitespace |> string-as-segments _ , [ whitespace, yes ]
      throw contextualized error unless error is void ; words

    {
      trim-space, trim-whitespace, is-empty-string,
      string-as-words
    }
