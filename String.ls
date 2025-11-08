
  do ->

    { create-error-context } = dependency 'prelude.error.Context'

    { argtype } = create-error-context 'value.String'

    string-size = (string) -> argtype '<String>' {string} ; string.length

    string-repeat = (string, count = 1) -> argtype '<String>' {string} ; argtype '<Number>' {count} ; Array count + 1 |> (* "#string")

    indent-string = (string, count = 2, indentation-char = ' ') -> argtype '<String>' {string} ; argtype '<Number>' {count} ; argtype '<String>' {indentation-char} ; "#{ string-repeat indentation-char, count }#string"

    pad = (value, length, padding = '0', is-prefix = no) ->

      argtype '<Number>' {length} ; argtype '<String>' {padding} ; argtype '<Boolean>' {is-prefix}
      repeated-padding = string-repeat padding, length + 1
      [ padded, index-start, index-end ] = if is-prefix then [ "#repeated-padding#value", -length ] else [ "#value#repeated-padding", 0, length ]
      padded.slice index-start, index-end

    lpad = (value, length, padding) -> pad value, length, padding, yes
    rpad = (value, length, padding) -> pad value, length, padding, no

    {
      string-size,
      string-repeat,
      indent-string,
      pad, lpad, rpad
    }