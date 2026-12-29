package servlets;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/bonjour")
public class BonjourServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String nom = escapeHtml(request.getParameter("nom"));
        String prenom = escapeHtml(request.getParameter("prenom"));

        response.setContentType("text/html;charset=UTF-8");

        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html lang=\"fr\">");
        out.println("<head><meta charset=\"UTF-8\"><title>Bienvenue</title></head>");
        out.println("<body>");
        if (nom.isEmpty() && prenom.isEmpty()) {
            out.println("<h1>Bienvenue !</h1>");
        } else {
            out.println("<h1>Bienvenue " + prenom + " " + nom + " !</h1>");
        }
        out.println("<p>Votre première requête Java Web fonctionne.</p>");
        out.println("<p><a href=\"index.jsp\">Retour au formulaire</a></p>");
        out.println("</body>");
        out.println("</html>");
    }

    private String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.trim()
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
}
