with open("src/main/webapp/admin/user-list.jsp", "r", encoding="utf-8") as f:
    for i, line in enumerate(f):
        if "${" in line:
            if line.count("${") != line.count("}"):
                print("Mismatch on line", i+1, line.strip())
