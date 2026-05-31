package com.itbank.interceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.web.servlet.HandlerInterceptor;

/**
 * 로그인이 필요한 페이지 보호.
 * 비로그인 상태에서 보호 경로 접근 시 500(NPE) 대신 로그인 페이지로 리다이렉트한다.
 * (적용 경로는 servlet-context.xml 의 <interceptors> 에서 지정)
 */
public class LoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
            throws Exception {
        HttpSession session = request.getSession();
        if (session.getAttribute("login") == null) {
            response.sendRedirect(request.getContextPath() + "/member/login");
            return false;
        }
        return true;
    }
}
