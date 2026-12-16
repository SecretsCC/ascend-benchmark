const sharp = require('sharp');
const fs=require('fs');
let data=fs.readFileSync(__dirname+'/Ascend950DT.svg');
async function render(){
  await sharp(data,{density:144}).png().toFile(__dirname+'/Ascend950DT.png');
  await sharp(__dirname+'/Ascend950DT.png').resize(1536).png().toFile(__dirname+'/preview.png')
}
render().catch(e=>{console.error(e);process.exit(1)})