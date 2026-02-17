# assembly_nasm

**Steps for using assembly language:**

1. Download and install [DOSBox](https://www.dosbox.com/download.php?main=1)
2. Clone or download this repository  
3. Create a file for assembly language code (`.asm`) in the same folder you have cloned or downloaded  
4. Write the following statements in DOSBox environment:  

   i) Shift the default directory to required:  
   ```bash
   > mount c d:\assembly_nasm
   > c:
   ```
   ii) For executing the file:
   ```bash
   > nasm filename.asm -o filename.com
   ```
   iii) For debugging the file:
   ```bash
   > afd filename.com
   ```
