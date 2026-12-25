<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  </div><!-- /page -->
  </div><!-- /main -->

  <div id="toast"></div>
  <script>
    (function () {
      var map = {
        "added": "Th\u00EAm th\u00E0nh c\u00F4ng!",
        "updated": "C\u1EADp nh\u1EADt th\u00E0nh c\u00F4ng!",
        "deleted": "\u0110\u00E3 x\u00F3a!",
        "resetpw": "Reset m\u1EADt kh\u1EA9u th\u00E0nh c\u00F4ng!",
        "error": "Kh\u00F4ng th\u1EC3 x\u00F3a v\u00EC \u0111\u00E3 ph\u00E1t sinh \u0111\u01A1n h\u00E0ng!"
      };
      var param = '<%=request.getParameter("toast")!=null?request.getParameter("toast"):""  %>';
      var cls = { "added": "t-success", "updated": "t-success", "deleted": "t-warning", "resetpw": "t-success", "error": "t-danger" };
      if (param && map[param]) {
        var el = document.getElementById("toast");
        el.textContent = map[param]; el.className = "show " + (cls[param] || "t-success");
        setTimeout(function () { el.className = "" }, 3000);
      }
      document.querySelectorAll(".alert").forEach(function (a) { setTimeout(function () { a.style.transition = "opacity .5s"; a.style.opacity = 0; setTimeout(function () { a.remove() }, 500) }, 3500) });
    })();
  </script>
  </body>

  </html>