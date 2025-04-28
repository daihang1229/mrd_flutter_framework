import os
import re

def update_json_serializable(file_path):
    with open(file_path, 'r', encoding='utf-8') as file:
        content = file.read()

    new_content = re.sub(r'@JsonSerializable\(\)', '@JsonSerializable(explicitToJson: true)', content)

    with open(file_path, 'w', encoding='utf-8') as file:
        file.write(new_content)

def process_directory(directory):
    for root, _, files in os.walk(directory):
        for file in files:
            if file.endswith('.dart'):
                file_path = os.path.join(root, file)
                update_json_serializable(file_path)
                print(f'Updated: {file_path}')

if __name__ == "__main__":
    directory = './lib'  # 修改为你的Dart文件所在的目录
    process_directory(directory)
