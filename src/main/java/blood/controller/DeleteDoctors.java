package blood.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import blood.model.DoctorsDao;


/**
 * Servlet implementation class DeleteUsers
 */
@WebServlet("/blood.controller.DeleteDoctors")
public class DeleteDoctors extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String emailid = request.getParameter("contactnumber");

		int status = DoctorsDao.deleteDoctors(emailid);
		if (status > 0)
			response.sendRedirect("viewDoctors.jsp?msg=deleted");
		else
			response.sendRedirect("viewDoctors.jsp?msg=error");
	}

}
