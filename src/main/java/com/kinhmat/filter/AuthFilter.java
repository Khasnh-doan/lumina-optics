package com.kinhmat.filter;
import com.kinhmat.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/admin/*")
public class AuthFilter implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest  hreq = (HttpServletRequest)  req;
        HttpServletResponse hres = (HttpServletResponse) res;
        HttpSession session = hreq.getSession(false);
        User user = session==null ? null : (User) session.getAttribute("loginUser");
        if(user==null || !user.isAdmin()){
            hres.sendRedirect(hreq.getContextPath()+"/login?error=auth");
        } else {
            chain.doFilter(req,res);
        }
    }
}
