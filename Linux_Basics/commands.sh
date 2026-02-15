#!/bin/bash

# --- 1. Creating and Renaming Files/Directories ---
echo "Task 1: Creating and Renaming..."
mkdir -p test_dir
touch test_dir/example.txt
mv test_dir/example.txt test_dir/renamed_example.txt
ls -R test_dir

# --- 2. Viewing File Contents ---
echo -e "\nTask 2: Viewing /etc/passwd contents..."
echo "--- Full Content (cat) ---"
cat /etc/passwd | head -n 10 # Showing first 10 to keep output clean
echo "--- First 5 Lines (head) ---"
head -n 5 /etc/passwd
echo "--- Last 5 Lines (tail) ---"
tail -n 5 /etc/passwd

# --- 3. Searching for Patterns ---
echo -e "\nTask 3: Searching for 'root' in /etc/passwd..."
grep "root" /etc/passwd

# --- 4. Zipping and Unzipping ---
echo -e "\nTask 4: Zipping and Unzipping..."
# Remove existing zip/dir to avoid conflicts
rm -f test_dir.zip
rm -rf unzipped_dir
zip -r test_dir.zip test_dir
unzip test_dir.zip -d unzipped_dir

# --- 5. Downloading Files ---
echo -e "\nTask 5: Downloading sample file..."
wget -q https://example.com/index.html -O sample.txt
ls -l sample.txt

# --- 6. Changing Permissions ---
echo -e "\nTask 6: Changing Permissions..."
touch secure.txt
chmod 444 secure.txt
ls -l secure.txt

# --- 7. Working with Environment Variables ---
echo -e "\nTask 7: Setting Environment Variable..."
export MY_VAR="Hello, Linux!"
echo "The value of MY_VAR is: $MY_VAR"

echo -e "\n--- Assignment Execution Complete ---"
