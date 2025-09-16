declare
\insert 'D:/NTNU/TDT4165-PL/List.oz'
% % Task1
% % a)
fun {Lex Input}
    {String.tokens Input & }
end
{System.show {Lex "1 2 + 3 *"}}

% b)
fun {Tokenize Lexemes}
    case Lexemes of nil then
        nil
    []N|T then
        case N of 
        "+" then operator(type:plus)|{Tokenize T}
        [] "-" then operator(type:minus)|{Tokenize T}
        [] "*" then operator(type:multiply)|{Tokenize T}
        [] "/" then operator(type:divide)|{Tokenize T}
        [] "p" then command(print)|{Tokenize T}  % for d)
        [] "d" then command(duplicate)|{Tokenize T}  % for e)
        [] "i" then command(invert)|{Tokenize T}  % for f)
        [] "c" then command(clear)|{Tokenize T} % for g)
        else
            number({String.toInt N})|{Tokenize T}
        end
    end
end


{Show {Tokenize ["1" "2" "+" "3" "*"]}}

%c) 
fun {Interpret Tokens}
    case Tokens of nil then
        nil
    [] number(N)|T then
        {Interpret T N|nil}
    [] operator(type:plus)|T then
        case {Interpret T} of A|B|R then
            (A+B)|R
        end
    [] operator(type:minus)|T then
        case {Interpret T} of A|B|R then
            (B-A)|R 
        end
    [] operator(type:multiply)|T then
        case {Interpret T} of A|B|R then
            (A*B)|R
        end
    [] operator(type:divide)|T then
        case {Interpret T} of A|B|R then
            (B/A)|R
        end
    % for d)
    [] command(print)|T then
        local Stack = {Interpret T} in
            {System.show {Reverse Stack}}
            Stack
        end
    % for e)
    [] command(duplicate)|T then
        case {Interpret T} of H|T then
            H|H|T
        end
    % for f)
    [] command(invert)|T then 
        case {Interpret T} of H|T then
            (~H)|T 
        end
    % for g)
    [] command(clear)|T then 
        case {Interpret T} of H|T then
            {Interpret T}
    end
end
    
{Show {Interpret{Tokenize{Lex "1 2 3 +"}}}}

% d)
{Show {Interpret {Tokenize {Lex "1 2 p 3 +"}}}}


% e)
{Show {Interpret {Tokenize {Lex "1 2 3 + d"}}}}

% f)
{Show {Interpret {Tokenize {Lex "1 2 i 3 + *"}}}}

% g)
{Show {Interpret {Tokenize {Lex "1 2 3 + c 4 1 *"}}}}


% Task 2
