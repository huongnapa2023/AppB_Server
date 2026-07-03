<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AppB_Server.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>AppB - Server Integration</title>
    <style>
        .container {
            font-family: Arial, sans-serif;
            margin: 30px auto;
            padding: 20px;
            border: 3px solid #27ae60;
            width: 500px;
            border-radius: 15px;
            background-color: #f4fdf4;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        }
        .header { color: #27ae60; text-align: center; }
        .info-box { background: #fff; padding: 10px; border-radius: 5px; border-left: 5px solid #27ae60; margin-bottom: 15px; }
        .btn-send { background-color: #27ae60; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; }
        .btn-send:hover { background-color: #219150; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2 class="header">ỨNG DỤNG B (SERVER - TÍCH HỢP)</h2>
            <hr />
            
            <!-- HIỂN THỊ DỮ LIỆU TỪ APPA (TÍCH HỢP UI) -->
            <div class="info-box">
                <p><b>Tên SP nhận từ AppA:</b> <asp:Label ID="lblTen" runat="server" Text="..." ForeColor="#2c3e50"></asp:Label></p>
                <p><b>Giá nhận từ AppA:</b> <asp:Label ID="lblGia" runat="server" Text="..." ForeColor="#2c3e50"></asp:Label></p>
            </div>

            <hr />
            
            <!-- PHẦN NHẬP PHẢN HỒI -->
            <p><b>Nhập nội dung SendBack cho AppA:</b></p>
            <asp:TextBox ID="txtPhanHoi" runat="server" Width="100%" Height="30px" placeholder="Ví dụ: Đã nhận hàng..."></asp:TextBox>
            
            <p style="text-align: center; margin-top: 20px;">
                <!-- NÚT BẤM KÍCH HOẠT SQL VÀ PLUGIN -->
                <asp:Button ID="btnSendBack" runat="server" Text="LƯU SQL & PHẢN HỒI" OnClick="btnSendBack_Click" CssClass="btn-send" />
            </p>

            <br />
            <hr />
<h3 style="color: #27ae60; text-align: center;">DANH SÁCH DỮ LIỆU TRONG SQL SERVER</h3>
<div style="margin: 0 auto; width: 95%;">
    <asp:GridView ID="gvSanPham" runat="server" AutoGenerateColumns="False" 
        Width="100%" CellPadding="8" ForeColor="#333333" GridLines="None" 
        BorderColor="#27ae60" BorderStyle="Solid" BorderWidth="1px">
        <AlternatingRowStyle BackColor="White" />
        <Columns>
            <asp:BoundField DataField="Id" HeaderText="ID" />
            <asp:BoundField DataField="TenSP" HeaderText="Tên Sản Phẩm" />
            <asp:BoundField DataField="Gia" HeaderText="Giá Tiền" />
            <asp:BoundField DataField="PhanHoi" HeaderText="Phản Hồi" />
<asp:BoundField DataField="NgayNhan" HeaderText="Ngày Nhận" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
        </Columns>
        <HeaderStyle BackColor="#27ae60" Font-Bold="True" ForeColor="White" />
        <RowStyle BackColor="#f2f9f2" />
    </asp:GridView>
</div>
            <!-- HIỂN THỊ TRẠNG THÁI HỆ THỐNG -->
            <asp:Label ID="lblKetQua" runat="server" Text="" Font-Italic="true"></asp:Label>
        </div>
    </form>
</body>
</html>