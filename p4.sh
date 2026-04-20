#!/bin/bash

output_file="out.csv"
input_file=${1--}

# Write the CSV header
echo "Timestamp;Description;Time" > "$output_file"

# Process each line in the input file
while IFS= read -r line; do
    if echo "$line" | grep -q "Action"; then
        # Extract the description (everything before the time)
		timestamp=$(echo "$line"| awk '{print $1}')
		
        description=$(echo "$line"| grep Action | cut -d ' ' -f4- |awk '{$NF=""; $(NF-1)=""; print $0}')

        # Extract the time (second-to-last word)
        time=$(echo "$line" |grep Action | awk -F" " '{print $(NF-1)}')

        # Output to CSV
        echo "$timestamp;$description;$time" >> "$output_file"
    fi
done < "$input_file"

echo "CSV generation complete."