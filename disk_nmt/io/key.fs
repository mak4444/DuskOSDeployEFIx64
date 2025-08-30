unit io/key
: ?key abort"io/key not configured" ;
alias noop promptforkey
: key promptforkey begin ?key not while idle repeat ;
