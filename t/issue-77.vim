call textobj#user#plugin('newline', {
\   '-': {'pattern': '\n', 'select': 'n'},
\ })

describe 'single newline pattern'
  before
    new
    call setline(1, ['one', 'two', 'three', 'four'])
  end
  after
    close!
  end
  it 'selects only the next newline'
    call cursor(2, 2)
    normal dn
    Expect getline(1, '$') ==# ['one', 'twothree', 'four']
  end
end

describe 'multiline pattern selection'
  before
    new
    call setline(1, ['aaa foo', 'bar baz'])
  end
  after
    close!
  end
  it 'preserves a match spanning two lines'
    call cursor(1, 6)
    Expect textobj#user#select('foo\nbar', 'N', 'n') ==# [[1, 5], [2, 3]]
  end
  it 'does not join separate whitespace matches'
    call cursor(1, 7)
    Expect textobj#user#select('\S\zs\_s\+', 'N', 'n') ==# [[1, 8], [1, 8]]
  end
end
