import os
from openpyxl import Workbook

def create_excel(folder_path):
    # 获取文件夹名称
    folder_name = os.path.basename(folder_path)

    # 创建一个新的Excel工作簿
    wb = Workbook()
    ws = wb.active

    # 设置表头
    ws.append(['File Names'])

    # 获取文件夹中的所有文件，并按名称排序
    files = sorted(os.listdir(folder_path))

    # 将文件名按照名称顺序写入Excel表格
    for file_name in files:
        ws.append([file_name])

    # 保存Excel文件到输入的文件夹中
    excel_file_name = os.path.join(folder_path, f"Field_Name_{folder_name}.xlsx")
    wb.save(excel_file_name)
    print(f"Excel文件已创建：{excel_file_name}")

if __name__ == "__main__":
    # 获取用户输入的文件夹路径
    folder_path = input("请输入文件夹路径: ")

    # 检查输入的路径是否存在
    if os.path.exists(folder_path):
        create_excel(folder_path)
    else:
        print("错误：输入的文件夹路径不存在。")

