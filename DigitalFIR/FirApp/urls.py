from django.urls import path

from . import views

urlpatterns = [path("index.html", views.index, name="index"),
	       path('AdminLogin.html', views.AdminLogin, name="AdminLogin"), 
	       path('OfficerLoginAction', views.OfficerLoginAction, name="OfficerLoginAction"),
	       path('OfficerLogin.html', views.OfficerLogin, name="OfficerLogin"), 
	       path('AdminLoginAction', views.AdminLoginAction, name="AdminLoginAction"),
	       path('AddOfficer.html', views.AddOfficer, name="AddOfficer"),
	       path('AddOfficerAction', views.AddOfficerAction, name="AddOfficerAction"),
	       path('ViewOfficer', views.ViewOfficer, name="ViewOfficer"),
	       path('ViewFIR', views.ViewFIR, name="ViewFIR"),
	       path('AddFir.html', views.AddFir, name="AddFir"),
	       path('AddFirAction', views.AddFirAction, name="AddFirAction"),
	       path('AccessFir', views.AccessFir, name="AccessFir"),
	       path('AccessFirAction', views.AccessFirAction, name="AccessFirAction"),	
	       path('Aboutus.html', views.Aboutus, name="Aboutus"),
	       path('Contactus.html', views.Contactus, name="Contactus"),
]