import sys
import os
import pymysql
from PyQt6.QtWidgets import *
from PyQt6.QtGui import QPixmap, QFont, QIcon
from PyQt6.QtCore import Qt

# ==================== ПОДКЛЮЧЕНИЕ К БД ====================
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': 'root',
    'database': 'dem_exam2026',
    'charset': 'utf8mb4',
    'autocommit': True
}

def get_db_connection():
    return pymysql.connect(**DB_CONFIG)

# Глобальные переменные
current_user_name = ""
current_user_role = ""

# ==================== ОКНО АВТОРИЗАЦИИ ====================
class LoginForm(QWidget):
    def __init__(self):
        super().__init__()
        self.setWindowIcon(QIcon("images/icon.ico"))
        self.setWindowTitle("Авторизация")
        self.setFixedSize(350, 250)
        self.setStyleSheet("background-color: #f0f0f0;")
        
        try:
            db = get_db_connection()
            db.close()
            print("Подключение к БД успешно")
        except Exception as e:
            QMessageBox.critical(self, "Ошибка", f"Не удалось подключиться к БД:\n{str(e)}")
            sys.exit(1)
        
        layout = QVBoxLayout()
        layout.setSpacing(15)
        
        title = QLabel("Вход в систему")
        title.setAlignment(Qt.AlignmentFlag.AlignCenter)
        title.setStyleSheet("font-size: 20px; font-weight: bold; padding: 10px; color: black;")
        layout.addWidget(title)
        
        self.login_edit = QLineEdit()
        self.login_edit.setPlaceholderText("Логин")
        self.login_edit.setStyleSheet("padding: 8px; font-size: 14px; background-color: white; color: black; border: 1px solid #ccc; border-radius: 4px;")
        layout.addWidget(self.login_edit)
        
        self.password_edit = QLineEdit()
        self.password_edit.setPlaceholderText("Пароль")
        self.password_edit.setEchoMode(QLineEdit.EchoMode.Password)
        self.password_edit.setStyleSheet("padding: 8px; font-size: 14px; background-color: white; color: black; border: 1px solid #ccc; border-radius: 4px;")
        layout.addWidget(self.password_edit)
        
        btn_layout = QHBoxLayout()
        
        self.login_btn = QPushButton("Войти")
        self.login_btn.setStyleSheet("background-color: #4CAF50; color: white; padding: 8px; font-size: 14px; border-radius: 5px;")
        self.login_btn.clicked.connect(self.login)
        
        self.skip_btn = QPushButton("Пропустить (гость)")
        self.skip_btn.setStyleSheet("background-color: #f44336; color: white; padding: 8px; font-size: 14px; border-radius: 5px;")
        self.skip_btn.clicked.connect(self.skip)
        
        btn_layout.addWidget(self.login_btn)
        btn_layout.addWidget(self.skip_btn)
        layout.addLayout(btn_layout)
        self.setLayout(layout)
    
    def skip(self):
        global current_user_name, current_user_role
        current_user_name = "Гость"
        current_user_role = "Пользователь"
        print(f"Гость: {current_user_name}, {current_user_role}")
        self.open_items()
    
    def login(self):
        global current_user_name, current_user_role
        login = self.login_edit.text()
        password = self.password_edit.text()
        
        if not login or not password:
            QMessageBox.warning(self, "Ошибка", "Введите логин и пароль")
            return
        
        try:
            db = get_db_connection()
            cursor = db.cursor()
            cursor.execute("SELECT fio, role FROM user WHERE login=%s AND password=%s", (login, password))
            result = cursor.fetchone()
            cursor.close()
            db.close()
        except Exception as e:
            QMessageBox.critical(self, "Ошибка БД", str(e))
            return
        
        if not result:
            QMessageBox.warning(self, "Ошибка", "Неверный логин или пароль")
            return
        
        current_user_name = result[0]
        current_user_role = result[1]
        print(f"Вошёл: {current_user_name}, роль: {current_user_role}")
        self.open_items()
    
    def open_items(self):
        self.items_window = ItemsWindow()
        self.items_window.show()
        self.close()

# ==================== КАРТОЧКА ТОВАРА ====================
class ItemCard(QFrame):
    def __init__(self, item_data):
        super().__init__()
        self.setWindowIcon(QIcon("images/icon.ico"))
        self.item_data = item_data
        self.setup_ui()
    
    def setup_ui(self):
        id_tovars, articul, name_tovar, ed_izm, cena, postv, proizv, category, skidka, quantity, description, photo = self.item_data
        
        self.setFrameStyle(QFrame.Shape.Box | QFrame.Shadow.Raised)
        self.setLineWidth(2)
        
        main_layout = QHBoxLayout()
        main_layout.setSpacing(15)
        main_layout.setContentsMargins(10, 10, 10, 10)
        
        # ===== ФОТО =====
        photo_label = QLabel()
        photo_label.setFixedSize(120, 120)
        photo_label.setAlignment(Qt.AlignmentFlag.AlignCenter)
        photo_label.setStyleSheet("border: 1px solid gray; background-color: white; border-radius: 8px;")
        
        # Загружаем фото из папки images
        if photo and photo != "None" and photo != "":
            image_path = os.path.join("images", photo)
            if os.path.exists(image_path):
                pix = QPixmap(image_path)
                if not pix.isNull():
                    photo_label.setPixmap(pix.scaled(120, 120, Qt.AspectRatioMode.KeepAspectRatio, Qt.TransformationMode.SmoothTransformation))
                else:
                    photo_label.setText(" ")
                    photo_label.setStyleSheet("font-size: 40px; border: 1px solid gray; background-color: white; border-radius: 8px;")
            else:
                photo_label.setText(" ")
                photo_label.setStyleSheet("font-size: 40px; border: 1px solid gray; background-color: white; border-radius: 8px;")
        else:
            photo_label.setText(" ")
            photo_label.setStyleSheet("font-size: 40px; border: 1px solid gray; background-color: white; border-radius: 8px;")
        
        main_layout.addWidget(photo_label)
        
        # ===== ИНФОРМАЦИЯ =====
        info_widget = QWidget()
        info_layout = QVBoxLayout()
        info_layout.setSpacing(5)
        
        title = QLabel(f"<b>{name_tovar}</b>")
        title.setStyleSheet("font-size: 16px; color: black;")
        info_layout.addWidget(title)
        
        cat_label = QLabel(f"{category}")
        cat_label.setStyleSheet("color: black;")
        info_layout.addWidget(cat_label)
        
        if description and description != "None":
            short_desc = description[:100] + '...' if len(description) > 100 else description
            desc_label = QLabel(f"{short_desc}")
            desc_label.setStyleSheet("color: black;")
            info_layout.addWidget(desc_label)
        
        if proizv and proizv != "None":
            proizv_label = QLabel(f"Производитель: {proizv}")
            proizv_label.setStyleSheet("color: black;")
            info_layout.addWidget(proizv_label)
        if postv and postv != "None":
            postv_label = QLabel(f"Поставщик: {postv}")
            postv_label.setStyleSheet("color: black;")
            info_layout.addWidget(postv_label)
        
        # Цена со скидкой
        if skidka and skidka > 0:
            new_price = cena - (cena * skidka / 100)
            price_layout = QHBoxLayout()
            price_layout.setContentsMargins(0, 0, 0, 0)
            old_price = QLabel(f"{cena:.2f} ₽")
            old_price.setStyleSheet("color: red; text-decoration: line-through;")
            new_price_label = QLabel(f"{new_price:.2f} ₽")
            new_price_label.setStyleSheet("color: green; font-weight: bold; font-size: 14px;")
            disc_text = QLabel(f"  (скидка {skidka}%)")
            disc_text.setStyleSheet("color: black;")
            price_layout.addWidget(old_price)
            price_layout.addWidget(new_price_label)
            price_layout.addWidget(disc_text)
            price_widget = QWidget()
            price_widget.setLayout(price_layout)
            info_layout.addWidget(price_widget)
        else:
            price_label = QLabel(f"{cena:.2f} ₽")
            price_label.setStyleSheet("color: black;")
            info_layout.addWidget(price_label)
        
        if ed_izm and ed_izm != "None":
            ed_label = QLabel(f"{ed_izm}")
            ed_label.setStyleSheet("color: black;")
            info_layout.addWidget(ed_label)
        
        stock_label = QLabel(f"На складе: {quantity} шт.")
        if quantity == 0:
            stock_label.setText("НЕТ В НАЛИЧИИ")
            stock_label.setStyleSheet("color: red; font-weight: bold;")
        elif quantity < 5:
            stock_label.setStyleSheet("color: orange; font-weight: bold;")
        else:
            stock_label.setStyleSheet("color: black;")
        info_layout.addWidget(stock_label)
        
        info_widget.setLayout(info_layout)
        main_layout.addWidget(info_widget, 1)
        
        # ===== СКИДКА =====
        discount_widget = QWidget()
        discount_widget.setFixedWidth(70)
        discount_layout = QVBoxLayout()
        disc_value = skidka if skidka else 0
        disc_label = QLabel(f"{disc_value}%")
        disc_label.setAlignment(Qt.AlignmentFlag.AlignCenter)
        disc_label.setStyleSheet("border: 2px solid red; border-radius: 15px; padding: 10px; font-weight: bold; font-size: 18px; color: red; background-color: white;")
        discount_layout.addWidget(disc_label)
        discount_widget.setLayout(discount_layout)
        main_layout.addWidget(discount_widget)
        
        self.setLayout(main_layout)
        
        # Подсветка фона
        if quantity == 0:
            self.setStyleSheet("QFrame { background-color: #D3D3D3; border-radius: 8px; margin: 5px; }")
        elif skidka and skidka > 15:
            self.setStyleSheet("QFrame { background-color: #008080; border-radius: 8px; margin: 5px; }")
        else:
            self.setStyleSheet("QFrame { background-color: white; border-radius: 8px; margin: 5px; }")

# ==================== ОКНО СПИСКА ТОВАРОВ ====================
class ItemsWindow(QWidget):
    def __init__(self):
        super().__init__()
        self.setWindowIcon(QIcon("images/icon.ico"))
        self.setWindowTitle("Товары")
        self.setGeometry(100, 100, 1100, 700)
        self.setStyleSheet("background-color: #f5f5f5;")
        
        main_layout = QVBoxLayout()
        main_layout.setSpacing(10)
        main_layout.setContentsMargins(10, 10, 10, 10)
        
        # ВЕРХНЯЯ ПАНЕЛЬ
        top_panel = QWidget()
        top_panel.setStyleSheet("background-color: white; border-radius: 5px;")
        top_layout = QHBoxLayout()
        
        exit_btn = QPushButton("Выйти")
        exit_btn.clicked.connect(self.back_to_login)
        exit_btn.setStyleSheet("background-color: #f44336; color: white; padding: 8px 15px; border-radius: 5px;")
        top_layout.addWidget(exit_btn)
        
        logo_label = QLabel("Магазин строительных материалов")
        logo_label.setStyleSheet("font-size: 18px; font-weight: bold; color: black;")
        top_layout.addWidget(logo_label)
        
        top_layout.addStretch()
        
        user_label = QLabel(f"{current_user_name} ({current_user_role})")
        user_label.setStyleSheet("font-size: 12px; color: gray;")
        top_layout.addWidget(user_label)
        
        top_panel.setLayout(top_layout)
        main_layout.addWidget(top_panel)
        
        # ПАНЕЛЬ ФИЛЬТРОВ (только для менеджера и админа)
        if current_user_role in ["Менеджер", "Администратор"]:
            filter_panel = QWidget()
            filter_panel.setStyleSheet("background-color: white; border-radius: 5px; padding: 5px;")
            filter_layout = QHBoxLayout()
            
            search_label = QLabel("Поиск:")
            search_label.setStyleSheet("color: black;")
            filter_layout.addWidget(search_label)
            self.search_edit = QLineEdit()
            self.search_edit.setPlaceholderText("Название, категория...")
            self.search_edit.setStyleSheet("background-color: white; color: black; border: 1px solid #ccc; border-radius: 4px;")
            filter_layout.addWidget(self.search_edit)
            
            sort_label = QLabel("Сортировка по складу:")
            sort_label.setStyleSheet("color: black;")
            filter_layout.addWidget(sort_label)
            self.sort_combo = QComboBox()
            self.sort_combo.addItems(["По умолчанию", "По возрастанию", "По убыванию"])
            self.sort_combo.setStyleSheet("color: black;")
            filter_layout.addWidget(self.sort_combo)
            
            filter_layout.addStretch()
            filter_panel.setLayout(filter_layout)
            main_layout.addWidget(filter_panel)
            
            self.search_edit.textChanged.connect(self.load_items)
            self.sort_combo.currentTextChanged.connect(self.load_items)
        
        # ОБЛАСТЬ ДЛЯ ТОВАРОВ
        self.scroll_area = QScrollArea()
        self.scroll_area.setWidgetResizable(True)
        self.scroll_area.setStyleSheet("border: none; background-color: transparent;")
        
        self.items_widget = QWidget()
        self.items_layout = QVBoxLayout()
        self.items_layout.setSpacing(15)
        self.items_layout.setAlignment(Qt.AlignmentFlag.AlignTop)
        self.items_widget.setLayout(self.items_layout)
        self.scroll_area.setWidget(self.items_widget)
        main_layout.addWidget(self.scroll_area)
        
        self.setLayout(main_layout)
        self.load_items()
    
    def back_to_login(self):
        global current_user_name, current_user_role
        current_user_name = ""
        current_user_role = ""
        self.login_form = LoginForm()
        self.login_form.show()
        self.close()
    
    def load_items(self):
        # Очистка
        while self.items_layout.count():
            item = self.items_layout.takeAt(0)
            if item.widget():
                item.widget().deleteLater()
        
        try:
            db = get_db_connection()
            cursor = db.cursor()
            
            query = """SELECT id_tovars, articul, name_tovar, ed_izm, cena, postv, proizv, category, skidka, quantity, description, photo 
                       FROM tovars WHERE 1=1"""
            params = []
            
            if current_user_role in ["Менеджер", "Администратор"] and hasattr(self, 'search_edit'):
                search_text = self.search_edit.text().strip()
                if search_text:
                    query += " AND (LOWER(name_tovar) LIKE %s OR LOWER(category) LIKE %s OR LOWER(description) LIKE %s)"
                    search_param = f"%{search_text.lower()}%"
                    params.extend([search_param, search_param, search_param])
                
                sort_order = self.sort_combo.currentText()
                if sort_order == "По возрастанию":
                    query += " ORDER BY quantity ASC"
                elif sort_order == "По убыванию":
                    query += " ORDER BY quantity DESC"
                else:
                    query += " ORDER BY name_tovar"
            else:
                query += " ORDER BY name_tovar"
            
            cursor.execute(query, params)
            items = cursor.fetchall()
            cursor.close()
            db.close()
            
        except Exception as e:
            QMessageBox.critical(self, "Ошибка БД", str(e))
            return
        
        if not items:
            empty_label = QLabel("Товаров не найдено")
            empty_label.setAlignment(Qt.AlignmentFlag.AlignCenter)
            empty_label.setStyleSheet("font-size: 18px; color: gray; padding: 50px;")
            self.items_layout.addWidget(empty_label)
            return
        
        for item in items:
            card = ItemCard(item)
            self.items_layout.addWidget(card)
        
        count_label = QLabel(f"Найдено товаров: {len(items)}")
        count_label.setStyleSheet("color: gray; padding: 5px;")
        self.items_layout.addWidget(count_label)

# ==================== ЗАПУСК ====================
if __name__ == "__main__":
    app = QApplication(sys.argv)
    app.setFont(QFont("Segoe UI", 10))
    window = LoginForm()
    window.show()
    sys.exit(app.exec())

#  Полный список для твоего проекта
# Установка всех нужных библиотек
# pip install PyQt6 pymysql

# Проверка версий
# pip show PyQt6
# pip show pymysql

# pip install pyinstaller
# pyinstaller --onefile --windowed --name="МагазинСтройматериалов" --icon="images/icon.ico" main.py
# или
# pyinstaller main.py
# или
# pyinstaller --windowed --name="МоеПриложение" main.py


# клон
# git clone https://github.com/AlinaEvlanteva/demo_exam
# git clone https://github.com/tavemirlli/dem
# 
