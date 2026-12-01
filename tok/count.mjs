// reads JSON array of strings on stdin, prints JSON array of o200k token counts
import { encode } from 'gpt-tokenizer/encoding/o200k_base';
let buf=''; process.stdin.on('data',d=>buf+=d).on('end',()=>{
  const arr=JSON.parse(buf); process.stdout.write(JSON.stringify(arr.map(s=>encode(s).length)));
});
