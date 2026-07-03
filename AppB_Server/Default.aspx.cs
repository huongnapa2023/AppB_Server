using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
namespace AppB_Server
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Hiển thị bảng dữ liệu ngay khi mở trang
                LoadData();

                // Nhận dữ liệu từ AppA gửi sang
                if (Request.QueryString["name"] != null && Request.QueryString["price"] != null)
                {
                    lblTen.Text = Request.QueryString["name"];
                    lblGia.Text = Request.QueryString["price"];
                }
            }
        }

        // HÀM LẤY DỮ LIỆU TỪ SQL VÀ ĐỔ VÀO GRIDVIEW
        private void LoadData()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["ChuoiKetNoi"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "SELECT * FROM SanPhams ORDER BY NgayNhan DESC";
                    SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvSanPham.DataSource = dt;
                    gvSanPham.DataBind();
                }
            }
            catch (Exception ex)
            {
                lblKetQua.Text = "Lỗi khi load bảng: " + ex.Message;
                lblKetQua.ForeColor = System.Drawing.Color.Red;
            }
        }


        protected void btnSendBack_Click(object sender, EventArgs e)
        {
            string name = lblTen.Text;
            string price = lblGia.Text;
            string feedback = txtPhanHoi.Text;

            try
            {

                string connStr = ConfigurationManager.ConnectionStrings["ChuoiKetNoi"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "INSERT INTO SanPhams (TenSP, Gia , PhanHoi ) VALUES (@ten, @gia ,@phanhoi)";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@ten", name);
                    cmd.Parameters.AddWithValue("@gia", price);
                    cmd.Parameters.AddWithValue("@phanhoi", feedback);

                    conn.Open();
                    LoadData();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }


                RunLoggerPlugin(name, price, feedback);

                // Sau khi xong hết thì chuyển lời nhắn về cho AppA
                string urlAppA = "http://localhost/AppA_Client/Default.aspx?msg=" + Server.UrlEncode(feedback);
                Response.Redirect(urlAppA);
            }
            catch (Exception ex)
            {
                Response.Write("<h1 style='color:red'>LỖI HỆ THỐNG: " + ex.Message + "</h1>");
            }
        }

        // ĐÂY LÀ PHẦN GIẢ LẬP PLUGIN (CÁC HÀM XỬ LÝ RIÊNG BIỆT)
        private void RunLoggerPlugin(string name, string price, string msg)
        {
            string logPath = Server.MapPath("~/PluginLog.txt");
            string logContent = string.Format("[{0}] AppA sent: {1} ({2}). Feedback: {3}\n",
                                DateTime.Now.ToString(), name, price, msg);
            File.AppendAllText(logPath, logContent);
        }
    }
}
