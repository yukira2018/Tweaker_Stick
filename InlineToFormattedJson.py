#use to easily read ouput from "/data get" command
import json
import json5
import re
from pygments import highlight
from pygments.lexers import JsonLexer
from pygments.formatters import TerminalFormatter

inputdata = input("Input /data output: "+ "")

inputdata = inputdata.replace('*', '')

inputdata = re.sub(r'\[\s*[IBL]\s*;', '[', inputdata)

inputdata = re.sub(
    r'(?<![\w.])(-?\d+(?:\.\d+)?[bBsSlLfFdD])\b',
    r'"\1"',
    inputdata
)

data = json5.loads(inputdata)
formated_output = json.dumps(data,indent=2)
#print(formated_output)

colored = highlight(
    formated_output,
    JsonLexer(),
    TerminalFormatter()
)

print(colored)