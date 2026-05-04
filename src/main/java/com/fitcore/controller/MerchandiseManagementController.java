package com.fitcore.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.fitcore.model.MerchandiseModel;
import com.fitcore.service.MerchandiseService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/merchandise"})
public class MerchandiseManagementController extends HttpServlet {

    private MerchandiseService service = new MerchandiseService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<MerchandiseModel> list = service.getAllMerchandise();
        req.setAttribute("merchandiseList", list);
        req.getRequestDispatcher("/WEB-INF/pages/manageMerchandise.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        MerchandiseModel m = new MerchandiseModel();

        m.setItemName(req.getParameter("itemName"));
        m.setCategory(req.getParameter("category"));
        m.setPrice(Double.parseDouble(req.getParameter("price")));
        m.setStockQuantity(Integer.parseInt(req.getParameter("stockQuantity")));
        m.setSize(req.getParameter("size"));
        m.setStatus(req.getParameter("status"));

        boolean result = service.addMerchandise(m);
        send(resp, result, "Added");
    }

    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Map<String,String> data = parseBody(req);

        MerchandiseModel m = new MerchandiseModel();

        m.setMerchandiseId(Integer.parseInt(data.get("merchandiseId")));
        m.setItemName(data.get("itemName"));
        m.setCategory(data.get("category"));
        m.setPrice(Double.parseDouble(data.get("price")));
        m.setStockQuantity(Integer.parseInt(data.get("stockQuantity")));
        m.setSize(data.get("size"));
        m.setStatus(data.get("status"));

        boolean result = service.updateMerchandise(m);
        send(resp, result, "Updated");
    }

    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        boolean result = service.deleteMerchandise(id);
        send(resp, result, "Deleted");
    }

    private void send(HttpServletResponse resp, boolean ok, String msg) throws IOException {
        resp.setStatus(ok ? 200 : 400);
        resp.getWriter().write(msg);
    }

    private Map<String,String> parseBody(HttpServletRequest req) throws IOException {
        Map<String,String> map = new HashMap<>();
        StringBuilder sb = new StringBuilder();

        BufferedReader br = req.getReader();
        String line;

        while((line = br.readLine()) != null){
            sb.append(line);
        }

        for(String pair : sb.toString().split("&")){
            String[] kv = pair.split("=");
            if(kv.length == 2){
                map.put(
                    URLDecoder.decode(kv[0], StandardCharsets.UTF_8),
                    URLDecoder.decode(kv[1], StandardCharsets.UTF_8)
                );
            }
        }

        return map;
    }
}