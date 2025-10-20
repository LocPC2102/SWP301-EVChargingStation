package filter;

import java.io.IOException;
import java.util.Locale;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter("/*")
public class LanguageFilter implements Filter {

    @Override
    public void init(FilterConfig config) throws ServletException {
        // No initialization needed
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession();

        String langParam = req.getParameter("lang");

        if (langParam != null) {
            if (langParam.equals("en")) {
                session.setAttribute("currentLocale", Locale.ENGLISH);
            } else if (langParam.equals("vi")) {
                session.setAttribute("currentLocale", new Locale("vi", "VN"));
            } else {
                session.setAttribute("currentLocale", Locale.ENGLISH);
            }
        } else if (session.getAttribute("currentLocale") == null) {
            session.setAttribute("currentLocale", Locale.ENGLISH);
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // No cleanup needed
    }
}