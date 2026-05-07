import base64
import os
import random
from datetime import datetime

from django.contrib.auth.decorators import login_required
from django.core.mail import send_mail
from django.http import JsonResponse
from django.shortcuts import redirect, render
from django.contrib.auth import authenticate,login,logout
from django.contrib import messages
from django.contrib.auth.models import User,Group
from django.contrib.auth.hashers import make_password,check_password
from django.core.files.storage import FileSystemStorage

# from myapp.classify import check
from myapp.models import *
# Create your views here.


def login_get(request):
    if request.method == 'POST':
        username=request.POST['username']
        password=request.POST['password']

        user=authenticate(request,username=username,password=password)
        if user is not None:
            if user.groups.filter(name="admin").exists():
                login(request,user)
                return redirect('/myapp/adminhome/')
            elif user.groups.filter(name="expert").exists():
                login(request,user)
                return redirect('/myapp/experthome/')
            else:
                messages.warning(request,"Invalid")
                return redirect('/myapp/login_get/')
        else:
                messages.warning(request,"Invalid  username and password")
                return redirect('/myapp/login_get/')
    return render(request,'login.html')

@login_required(login_url='/myapp/login_get/')
def adminhome(request):
    return render(request,'admin/homeindex.html')

def forgotpassword(request):
    return render(request,'forgot.html')

def forgotPassword_otp(request):
    email=request.POST['email']
    try:
        user=User.objects.get(email=email)
    except User.DoesNotExist:
        messages.warning(request,'Email doesnt match')
        return redirect('/myapp/')
    otp=random.randint(100000,999999)
    request.session['otp']=str(otp)
    request.session['email'] = email

    send_mail('Your Verification Code',
    f'Your verification code is {otp}',
    settings.EMAIL_HOST_USER,
    [email],
    fail_silently=False)
    messages.success(request,'OTP sent To your Mail')
    return redirect('/myapp/verifyOtp/')

def verifyOtp(request):
    return render(request,'otpverification.html')

def verifyOtpPost(request):
    entered_otp=request.POST['entered_otp']
    if request.session.get('otp') == entered_otp:
        messages.success(request,'otp verified')
        return redirect('/myapp/new_password/')
    else:
        messages.warning(request,'Invalid OTP!!')
        return redirect('/myapp/verifyOtp/')

def new_password(request):
    return render(request,'otpverification.html')

def changePassword(request):
    newpassword=request.POST['newPassword']
    confirmPassword=request.POST['confirmPassword']
    if newpassword == confirmPassword:
        email=request.session.get('email')
        user = User.objects.get(email=email)
        user.set_password(confirmPassword)
        user.save()
        messages.success(request, 'Password Updated Successfully')
        return redirect('/myapp/login_get/')
    else:
        messages.warning(request, 'The password doesnt match!!')
        return redirect('/myapp/new_password/')








@login_required(login_url='/myapp/login_get/')
def addexpert(request):
    if request.method == 'POST':
        name = request.POST['name']
        email = request.POST['email']
        phone = request.POST['phone']
        place = request.POST['place']
        qualification = request.POST['qualification']
        district = request.POST['district']
        photo = request.FILES['photo']
        username = request.POST['username']
        password = request.POST['password']

        fs=FileSystemStorage()
        path=fs.save(photo.name,photo)

        plogin = User.objects.create(username=username, password=make_password(password))
        plogin.save()
        plogin.groups.add(Group.objects.get(name="Expert"))

        pobj = Expert_table()
        pobj.name = name
        pobj.email = email
        pobj.place = place
        pobj.qualification = qualification
        pobj.district = district
        pobj.photo = path
        pobj.phone = phone
        pobj.LOGIN = plogin
        pobj.save()
        return redirect('/myapp/viewexpert/')
    else:
        return render(request, 'admin/view expert.html')

@login_required(login_url='/myapp/login_get/')
def viewexpert(request):
    res = Expert_table.objects.all()
    return render(request, 'admin/view expert.html', {'data': res})

@login_required(login_url='/myapp/login_get/')
def deleteexpert(request, id):
    res = Expert_table.objects.get(LOGIN=id).delete()
    var = User.objects.get(id=id).delete()
    return redirect('/myapp/viewexpert/')

@login_required(login_url='/myapp/login_get/')
def editexpert(request, id):
    res = Expert_table.objects.get(id=id)
    return render(request, 'admin/edit expert.html', {'data': res})

@login_required(login_url='/myapp/login_get/')
def editexpert_post(request):
    name = request.POST['name']
    email = request.POST['email']
    phone = request.POST['phone']
    place = request.POST['place']
    qualification = request.POST['qualification']
    district = request.POST['district']


    id = request.POST['id']

    hobj = Expert_table.objects.get(id=id)


    if 'photo' in request.FILES:
        fs = FileSystemStorage()
        photo = request.FILES['photo']
        path = fs.save(photo.name, photo)
        hobj.photo=path
        hobj.save()

    hobj.name = name
    hobj.email = email
    hobj.place = place
    hobj.qualification = qualification
    hobj.district = district

    hobj.phone = phone
    hobj.save()
    return redirect('/myapp/viewexpert/')




@login_required(login_url='/myapp/login_get/')
def changepassword(request):
    if request.method == "POST":
        oldpasspwrd= request.POST["cpassword"]
        newpassword= request.POST["npassword"]


        print(request.user)
        f=check_password(oldpasspwrd,request.user.password)
        if f:
            user=request.user
            user.set_password(newpassword)
            user.save()

            #update_session_auth_hash(request,user)
            messages.success(request, 'Password changed successfully')
            return redirect('/myapp/login/')
        else:
            messages.success(request, 'Password updated successfully. Please lgin try again')
            return redirect('/myapp/login_get/')


    return render(request,"admin/change password.html")

@login_required(login_url='/myapp/login_get/')
def logout_func(request):
     logout(request)
     return redirect('/myapp/login_get/')

@login_required(login_url='/myapp/login_get/')
def viewfeedback(request):
     res=Feedback_table.objects.all()
     return render(request,'admin/view feedback.html',{'data':res})


@login_required(login_url='/myapp/login_get/')
def viewstudent(request):
     res=Student_table.objects.all()
     return render(request,'admin/view students.html',{'data':res})





########################################


@login_required(login_url='/myapp/login_get/')
def expertchangepassword(request):
    if request.method == "POST":
        oldpasspwrd= request.POST["cpassword"]
        newpassword= request.POST["npassword"]


        print(request.user)
        f=check_password(oldpasspwrd,request.user.password)
        if f:
            user=request.user
            user.set_password(newpassword)
            user.save()

            #update_session_auth_hash(request,user)
            messages.success(request, 'Password changed successfully')
            return redirect('/myapp/login/')
        else:
            messages.success(request, 'Password updated successfully. Please lgin try again')
            return redirect('/myapp/login_get/')


    return render(request,"expert/change password.html")


@login_required(login_url='/myapp/login_get/')
def addtips(request):
    if request.method == 'POST':
        tips=request.POST['tips']
        details=request.POST['details']

        obj=Tips_table()
        obj.date=datetime.datetime.now().today()
        obj.tips=tips
        obj.details=details
        obj.EXPERT=Expert_table.objects.get(LOGIN=request.user.id)
        obj.save()
        return redirect('/myapp/viewtips/')
    return render(request,'expert/view tips.html')

@login_required(login_url='/myapp/login_get/')
def viewtips(request):
    res=Tips_table.objects.filter(EXPERT__LOGIN_id=request.user.id)
    return render(request,'expert/view tips.html',{'data':res})


@login_required(login_url='/myapp/login_get/')
def deletetips(request,id):
    Tips_table.objects.get(id=id).delete()
    return redirect('/myapp/viewtips/')



@login_required(login_url='/myapp/login_get/')
def edittips(request,id):
    res=Tips_table.objects.get(id=id)
    request.session['tid']=id
    return render(request,'expert/edit tips.html',{'data':res})

@login_required(login_url='/myapp/login_get/')
def edittips_post(request):
    tips = request.POST['tips']
    details = request.POST['details']

    obj = Tips_table.objects.get(id=request.session['tid'])
    obj.date = datetime.datetime.now().today()
    obj.tips = tips
    obj.details = details
    obj.EXPERT = Expert_table.objects.get(LOGIN=request.user.id)
    obj.save()
    return redirect('/myapp/viewtips/')

@login_required(login_url='/myapp/login_get/')
def experthome(request):
    return render(request,'expert/homeindex.html')



@login_required(login_url='/myapp/login_get/')
def addstudymaterials(request):
    if request.method == 'POST':
        tips=request.POST['title']
        file=request.FILES['file']

        fs = FileSystemStorage()
        path = fs.save(file.name, file)

        obj=Studymaterial_table()
        obj.date=datetime.datetime.now().today()
        obj.title=tips
        obj.file=path
        obj.EXPERT=Expert_table.objects.get(LOGIN=request.user.id)
        obj.save()
        return redirect('/myapp/viewstudymaterilas/')
    return render(request,'expert/view studymaterials.html')

@login_required(login_url='/myapp/login_get/')
def viewstudymaterilas(request):
    res=Studymaterial_table.objects.filter(EXPERT__LOGIN_id=request.user.id)
    return render(request,'expert/view studymaterials.html',{'data':res})


@login_required(login_url='/myapp/login_get/')
def deletestudymaterials(request,id):
    Studymaterial_table.objects.get(id=id).delete()
    return redirect('/myapp/viewstudymaterilas/')





@login_required(login_url='/myapp/login_get/')
def addtest(request):
    if request.method == 'POST':
        tips=request.POST['title']
        details=request.POST['details']
        level=request.POST['level']


        obj=Test_table()
        obj.date=datetime.datetime.now().today()
        obj.title=tips
        obj.details=details
        obj.level=level
        obj.EXPERT=Expert_table.objects.get(LOGIN=request.user.id)
        obj.save()
        return redirect('/myapp/viewtest/')
    return render(request,'expert/view test.html')


@login_required(login_url='/myapp/login_get/')
def viewtest(request):
    res=Test_table.objects.filter(EXPERT__LOGIN_id=request.user.id)
    return render(request,'expert/view test.html',{'data':res})


@login_required(login_url='/myapp/login_get/')
def deletetest(request,id):
    Test_table.objects.get(id=id).delete()
    return redirect('/myapp/viewtest/')

@login_required(login_url='/myapp/login_get/')
def edittest(request,id):
    res=Test_table.objects.get(id=id)
    request.session['tid']=id
    return render(request,'expert/edit test.html',{'data':res})

@login_required(login_url='/myapp/login_get/')
def edittest_post(request):
    title = request.POST['title']
    details = request.POST['details']
    level = request.POST['level']

    obj = Test_table.objects.get(id=request.session['tid'])
    obj.date = datetime.datetime.now().today()
    obj.title = title
    obj.details = details
    obj.level = level
    obj.EXPERT = Expert_table.objects.get(LOGIN=request.user.id)
    obj.save()
    return redirect('/myapp/viewtest/')

@login_required(login_url='/myapp/login_get/')
def addquestion(request,id):
    return render(request,'expert/add question.html',{'id':id})


@login_required(login_url='/myapp/login_get/')
def addquestion_post(request):
    question=request.POST['question']
    answer=request.POST['answer']
    type=request.POST['type']
    file=request.FILES['file']
    tid=request.POST['tid']
    start=request.POST['stime']
    stop=request.POST['etime']

    fs = FileSystemStorage()
    path = fs.save(file.name, file)

    obj=Question_table()
    obj.date=datetime.datetime.now().today()
    obj.question=question
    obj.file=path
    obj.answer=answer
    obj.type=type
    obj.startime=start
    obj.endtime=stop
    obj.TEST_id=tid
    obj.EXPERT=Expert_table.objects.get(LOGIN=request.user.id)
    obj.save()
    return redirect(f'/myapp/viewquestion/{tid}')


@login_required(login_url='/myapp/login_get/')
def viewquestion(request,id):
    res=Question_table.objects.filter(TEST_id=id)
    return render(request,'expert/view question.html',{'data':res})


@login_required(login_url='/myapp/login_get/')
def deletequestion(request,id):
    Question_table.objects.get(id=id).delete()
    # return redirect('/myapp/viewquestion/')
    return redirect(f'/myapp/viewquestion/{id}')



@login_required(login_url='/myapp/login_get/')
def editquestion(request,id):
    request.session['qid']=id
    res=Question_table.objects.get(id=id)
    return render(request,'expert/edit question.html',{'id':id,'data':res})


@login_required(login_url='/myapp/login_get/')
def editquestion_post(request):
    question=request.POST['question']
    answer=request.POST['answer']
    type=request.POST['type']
    tid=request.POST['tid']
    start = request.POST['stime']
    stop = request.POST['etime']

    obj=Question_table.objects.get(id=request.session['qid'])

    if 'file' in request.FILES:
        file = request.FILES['file']

        fs = FileSystemStorage()
        path = fs.save(file.name, file)
        obj.file = path
        obj.save()

    obj.date=datetime.datetime.now().today()
    obj.question=question

    obj.answer=answer
    obj.type=type
    obj.startime = start
    obj.endtime = stop
    obj.TEST_id=tid
    obj.EXPERT=Expert_table.objects.get(LOGIN=request.user.id)
    obj.save()
    return redirect(f'/myapp/viewquestion/{tid}')


@login_required(login_url='/myapp/login_get/')
def viewparent(request):
    res=Parent_table.objects.all()
    return render(request,'expert/view parent.html',{'data':res})

@login_required(login_url='/myapp/login_get/')
def viewreport(request,id):
    res=Medicalreport.objects.filter(STUDENT__PARENT_id=id)
    return render(request,'expert/view medical report.html',{'data':res})

@login_required(login_url='/myapp/login_get/')
def addguidline(request,id):
    return render(request,'expert/add guidline.html',{'id':id})


@login_required(login_url='/myapp/login_get/')
def addguidline_post(request):
    desc=request.POST['details']
    title=request.POST['title']

    tid=request.POST['tid']

    obj=Guidline()
    obj.date=datetime.datetime.now().today()
    obj.title=title
    obj.guidline=desc
    obj.MEDICALREPORT_id=tid
    obj.EXPERT=Expert_table.objects.get(LOGIN=request.user.id)
    obj.save()
    return redirect('/myapp/viewquestion/')


@login_required(login_url='/myapp/login_get/')
def viewguidline(request,id):
    request.session['gid']=id
    res=Guidline.objects.filter(MEDICALREPORT_id=id)
    return render(request,'expert/view quidline.html',{'data':res})



@login_required(login_url='/myapp/login_get/')
def deleteguidline(request,id):
    Guidline.objects.get(id=id).delete()
    b=request.session['gid']
    return redirect(f'/myapp/viewguidline/{b}')

@login_required(login_url='/myapp/login_get/')
def expert_view_result(request):
    res=Attend_table.objects.filter(QUESTION__TEST__EXPERT__LOGIN_id=request.user.id)
    return render(request,'expert/view result.html',{'data':res})



########################################


def chat(request,id):
    request.session["userid"] = id
    cid = str(request.session["userid"])
    request.session["new"] = cid
    qry = Parent_table.objects.get(LOGIN=cid)

    return render(request, "expert/Chat.html", {'photo': '/static/user.png', 'name': qry.name, 'toid': cid})

def chat_view(request):
    fromid = request.user.id
    toid = request.session["userid"]
    qry = Parent_table.objects.get(LOGIN=request.session["userid"])
    from django.db.models import Q

    res = Chat_table.objects.filter(Q(FROM_id=fromid,TO_id=toid) | Q(FROM_id=toid, TO_id=fromid)).order_by('id')
    l = []

    for i in res:
        l.append({"id": i.id, "message": i.message, "to": i.TO_id, "date": i.date, "from": i.FROM_id})

    return JsonResponse({'photo':'/static/user.png', "data": l, 'name': qry.name, 'toid': request.session["userid"]})

def chat_send(request, msg):
    lid = request.user.id
    toid = request.session["userid"]
    message = msg

    import datetime
    d = datetime.datetime.now().date()
    chatobt = Chat_table()
    chatobt.message = message
    chatobt.TO_id = toid
    chatobt.FROM_id = lid
    chatobt.date = d
    chatobt.save()

    return JsonResponse({"status": "ok"})




def User_sendchat(request):
    FROM_id=request.POST['from_id']
    TOID_id=request.POST['to_id']
    print(FROM_id)
    print(TOID_id)
    msg=request.POST['message']

    from  datetime import datetime
    c=Chat_table()
    c.FROM_id=FROM_id
    c.TO_id=TOID_id
    c.message=msg
    c.date=datetime.now()
    c.save()
    return JsonResponse({'status':"ok"})


def User_viewchat(request):
    fromid = request.POST["from_id"]
    toid = request.POST["to_id"]
    from django.db.models import Q

    res = Chat_table.objects.filter(Q(FROM_id=fromid, TO_id=toid) | Q(FROM_id=toid, TO_id=fromid)).order_by('id')
    l = []

    for i in res:
        l.append({"id": i.id, "msg": i.message, "from": i.FROM_id, "date": i.date, "to": i.TO_id})

    return JsonResponse({"status":"ok",'data':l})



#######################




def parent_login(request):
    print (request.POST)
    username=request.POST['name']
    password=request.POST['password']

    user=authenticate(request,username=username,password=password)
    if user is not None:
        if user.groups.filter(name="Parent").exists():
            login(request,user)
            print(request.user.id,'lllllllllllll')
            lid=request.user.id
            return JsonResponse({'status':'ok','lid':str(lid)})

        else:
            return JsonResponse({'status':'not ok'})
    else:
        return JsonResponse({'status': 'not ok'})

def register(request):
    name=request.POST['name']
    email=request.POST['email']
    phone=request.POST['phone']
    place=request.POST['place']
    district=request.POST['district']
    username=request.POST['username']
    password=request.POST['password']


    plogin = User.objects.create(username=username, password=make_password(password))
    plogin.save()
    plogin.groups.add(Group.objects.get(name="Parent"))

    obj=Parent_table()
    obj.LOGIN=plogin
    obj.name=name
    obj.email=email
    obj.place=place
    obj.district=district
    obj.phone=phone
    obj.save()
    return JsonResponse({'status':'ok'})


def add_children(request):
    name = request.POST['name']
    age = request.POST['age']
    photo = request.FILES['photo']
    lid=request.POST['lid']
    fs=FileSystemStorage()
    path=fs.save(photo.name,photo)
    print(request.user.id,'kk')
    obj=Student_table()
    obj.name=name
    obj.age=age
    obj.photo=path
    obj.PARENT=Parent_table.objects.get(LOGIN_id=lid)
    obj.save()
    return JsonResponse({'status':'ok'})


def view_children(request):
    lid=request.POST['lid']
    res=Student_table.objects.filter(PARENT__LOGIN_id=lid)
    l=[]
    for i in res:
        l.append({'id':i.id,'name':i.name,'age':i.age,

                  'photo': '/media/'+i.photo

                  })
    return JsonResponse({'status':'ok','data':l})


def edit_children(request):
    name = request.POST['name']
    age = request.POST['age']
    sid = request.POST['sid']
    obj = Student_table.objects.get(id=sid)
    if 'photo' in request.FILES:

        photo = request.FILES['photo']
        fs=FileSystemStorage()
        path=fs.save(photo.name,photo)
        obj.photo = path
        obj.save()

    obj.name=name
    obj.age=age

    obj.PARENT=Parent_table.objects.get(LOGIN=request.user.id)
    obj.save()
    return JsonResponse({'status':'ok'})

def edit_child(request):
    sid=request.POST['sid']
    s=Student_table.objects.get(id=sid)
    return JsonResponse({'status': 'ok','name':s.name,'age':s.age,'photo':'/media/'+i.photo})

def delete_student(request):
    sid=request.POST['sid']
    Student_table.objects.get(id=sid).delete()
    return JsonResponse({'status':'ok'})


def view_experts(request):
    res=Expert_table.objects.all()
    l=[]
    for i in res:
        l.append({'id':i.id,
                  'name':i.name,
                  'qualification':i.qualification,
                  'email':i.email,
                  'phone':i.phone,
                  'LOGIN':i.LOGIN.id,
                  'photo':'/media/'+i.photo,'place':i.place})
    return JsonResponse({'status':'ok','data':l})


def add_medical_report(request):
    details = request.POST['details']
    sid = request.POST['sid']
    file = request.FILES['file']
    fs = FileSystemStorage()
    path = fs.save(file.name, file)
    obj = Medicalreport()
    obj.file = path
    obj.details = details
    obj.STUDENT_id=sid
    obj.date=datetime.datetime.now().today()
    obj.save()
    return JsonResponse({'status': 'ok'})


def view_medical_report(request):
    sid=request.POST['sid']
    res = Medicalreport.objects.filter(STUDENT_id=sid)
    l = []
    for i in res:
        l.append({'id': i.id,
                  'file': i.file,
                  'details': i.details,
                  'date': i.date})
    return JsonResponse({'status': 'ok', 'data': l})


def delete_medical_report(request):
    sid = request.POST['sid']
    Medicalreport.objects.get(id=sid).delete()
    return JsonResponse({'status': 'ok'})



def view_guidline(request):
    gid=request.POST['gid']
    res = Guidline.objects.filter(MEDICALREPORT_id=gid)
    l = []
    for i in res:
        l.append({'id': i.id,
                  'guidline': i.guidline,
                  'title': i.title,
                  'expert': i.EXPERT.name,
                  'date': i.date})
    return JsonResponse({'status': 'ok', 'data': l})

def view_test(request):
    eid=request.POST['eid']
    res = Test_table.objects.filter(EXPERT_id=eid)
    l = []
    for i in res:
        l.append({'id': i.id,
                  'level': i.level,
                  'title': i.title,
                  'details': i.details,
                  'date': i.date})
    return JsonResponse({'status': 'ok', 'data': l})


def view_questions(request):
    tid=request.POST['tid']
    res = Question_table.objects.filter(TEST_id=tid)
    l = []
    for i in res:
        l.append({'id': i.id,
                  'question': i.question,
                  'type': i.type,
                  'stime': i.startime,
                  'etime': i.endtime,
                  'file': '/media/'+i.file,
                  'date': i.date})
    return JsonResponse({'status': 'ok', 'data': l})



# def attend_exam(request):
#     eid = request.POST['qid']
#     solution = request.POST['solution']
#     lid = request.POST['lid']
#     obj = Attend_table()
#     obj.QUESTION_id = eid
#     obj.STUDENT = Student_table.objects.get(PARENT__LOGIN_id=lid)
#     obj.date=datetime.now().today()
#     obj.time=datetime.now().time()
#     obj.mark='pending'
#     obj.solution=solution
#     obj.save()
#     return JsonResponse({'status': 'ok'})

def view_study_material(request):
    res = Studymaterial_table.objects.all()
    l = []
    for i in res:
        l.append({'id': i.id,
                  'file': '/media/'+i.file,
                  'title': i.title,
                  'expert': i.EXPERT.name,
                  'date': i.date})
    return JsonResponse({'status': 'ok', 'data': l})

def view_tips(request):
    res = Tips_table.objects.all()
    l = []
    for i in res:
        l.append({'id': i.id,
                  'tips': i.tips,
                  'details': i.details,
                  'expert': i.EXPERT.name,
                  'date': i.date})
    return JsonResponse({'status': 'ok', 'data': l})

def send_feedback(request):
    feedback = request.POST['feedback']
    rating = request.POST['rating']
    lid = request.POST['lid']
    obj = Feedback_table()
    obj.PARENT = Parent_table.objects.get(LOGIN_id=lid)
    obj.date=datetime.datetime.now().today()
    obj.feedback=feedback
    obj.rating=rating
    obj.save()
    return JsonResponse({'status': 'ok'})

def view_results(request):
    sid=request.POST['lid']
    res = Attend_table.objects.filter(STUDENT__PARENT__LOGIN_id=sid)
    l = []
    for i in res:
        l.append({'id': i.id,
                  'mark': i.mark,
                  'question': i.QUESTION.question,
                  'sname': i.STUDENT.name,
                  'solution': i.solution,
                  'time': i.time,
                  'date': i.date})
    return JsonResponse({'status': 'ok', 'data': l})



from difflib import SequenceMatcher


# def attend_exam(request):
#     eid = request.POST['qid']
#     solution = request.POST['solution']
#     lid = request.POST['lid']
#     # Fetch student and question objects
#     student = Student_table.objects.get(PARENT__LOGIN_id=lid)
#     question = Question_table.objects.get(id=eid)
#     # Compute similarity between solution and answer
#     correct_answer = question.answer
#     similarity_ratio = SequenceMatcher(None, solution.lower(), correct_answer.lower()).ratio()
#     similarity_percent = round(similarity_ratio * 100, 2)
#     # Determine mark based on endtime
#     now_time = datetime.datetime.now().time()
#     # Convert question.endtime (string) to time object
#     end_time_obj = datetime.datetime.strptime(question.endtime, "%I:%M %p").time()
#     if similarity_percent >= 70:  # example threshold for similarity
#         if now_time <= end_time_obj:
#             mark = 1  # full mark
#         else:
#             mark = 0.5  # half mark if after endtime
#     else:
#         mark = 0  # similarity too low
#
#     # Save attend record
#
#     if Attend_table.objects.filter(STUDENT=student, QUESTION=question).exists():
#         return JsonResponse({
#             'status': 'error',
#             'message': 'You have already submitted this question.'
#         })
#
#     obj = Attend_table()
#     obj.QUESTION = question
#     obj.STUDENT = student
#     obj.date = datetime.datetime.now().date()
#     obj.time = datetime.datetime.now().time()
#     obj.mark = mark
#     obj.solution = solution
#     obj.save()
#
#     return JsonResponse({
#         'status': 'ok',
#         'similarity_percent': similarity_percent,
#         'mark': mark,
#         'message': f'Solution similarity: {similarity_percent}%, Mark awarded: {mark}'
#     })






# def attend_exam(request):
#     import datetime
#     from difflib import SequenceMatcher
#
#     eid = request.POST['qid']
#     solution = request.POST['solution']
#     lid = request.POST['lid']
#
#     student = Student_table.objects.get(PARENT__LOGIN_id=lid)
#     question = Question_table.objects.get(id=eid)
#
#     # ✅ Calculate similarity
#     correct_answer = question.answer
#     similarity_ratio = SequenceMatcher(None, solution.lower(), correct_answer.lower()).ratio()
#     similarity_percent = round(similarity_ratio * 100, 2)
#
#     # ✅ Current time
#     now = datetime.datetime.now()
#     now_time = now.time()
#
#     # ✅ Convert endtime to time object
#     end_time_obj = datetime.datetime.strptime(question.endtime, "%I:%M %p").time()
#
#     # ✅ Calculate mark
#     if similarity_percent >= 70:
#         if now_time <= end_time_obj:
#             mark = 1
#         else:
#             mark = 0.5
#     else:
#         mark = 0
#
#     # ✅ Prevent duplicate submission
#     if Attend_table.objects.filter(STUDENT=student, QUESTION=question).exists():
#         return JsonResponse({'status': 'error', 'message': 'Already submitted.'})
#
#     # ✅ Calculate solving time if starttime stored in Question
#     start_time_obj = datetime.datetime.strptime(question.starttime, "%I:%M %p").time()
#     solving_seconds = (datetime.datetime.combine(now.date(), now_time) -
#                        datetime.datetime.combine(now.date(), start_time_obj)).total_seconds()
#
#     # ✅ Save record
#     obj = Attend_table()
#     obj.QUESTION = question
#     obj.STUDENT = student
#     obj.date = now.date()
#     obj.time = now_time
#     obj.mark = mark
#     obj.solution = solution
#     obj.solving_time = solving_seconds  # <-- add column in model
#     obj.save()
#
#     # ✅ Autism prediction (simple rule-based)
#     # Example: If solving_time is too high + low marks → higher autism likelihood
#     if solving_seconds > 120 and mark == 0:
#         prediction = "High risk"
#     elif solving_seconds > 60 and mark <= 0.5:
#         prediction = "Moderate risk"
#     else:
#         prediction = "Low risk"
#
#     return JsonResponse({
#         'status': 'ok',
#         'similarity_percent': similarity_percent,
#         'mark': mark,
#         'solving_time': solving_seconds,
#         'prediction': prediction,
#         'message': f'Similarity: {similarity_percent}%, Mark: {mark}, Prediction: {prediction}'
#     })


from django.http import JsonResponse
import datetime
from .models import Student_table, Question_table, Attend_table, Result


def attend_exam(request):
    if request.method != "POST":
        return JsonResponse({'status': 'error', 'message': 'Invalid request method'})

    try:
        eid = request.POST['qid']
        solution = request.POST['solution']
        lid = request.POST['lid']

        student = Student_table.objects.get(PARENT__LOGIN_id=lid)
        question = Question_table.objects.get(id=eid)

        # ✅ Clean answers
        solution_clean = solution.strip().lower()
        correct_clean = question.answer.strip().lower()

        # ✅ Word Overlap Similarity
        solution_words = set(solution_clean.split())
        correct_words = set(correct_clean.split())
        if correct_words:
            similarity_percent = round((len(solution_words & correct_words) / len(correct_words)) * 100, 2)
        else:
            similarity_percent = 0

        # ✅ Current time
        now = datetime.datetime.now()
        now_time = now.time()

        # ✅ Convert endtime
        end_time_obj = datetime.datetime.strptime(question.endtime, "%I:%M %p").time()

        # ✅ Calculate mark
        if similarity_percent >= 50:
            mark = 1 if now_time <= end_time_obj else 0.5
        else:
            mark = 0

        # ✅ Prevent duplicate
        if Attend_table.objects.filter(STUDENT=student, QUESTION=question).exists():
            return JsonResponse({'status': 'already_submitted', 'message': 'You already submitted this question'})

        # ✅ Solving time
        start_time_obj = datetime.datetime.strptime(question.startime, "%I:%M %p").time()
        solving_seconds = (datetime.datetime.combine(now.date(), now_time) -
                           datetime.datetime.combine(now.date(), start_time_obj)).total_seconds()

        # ✅ Save Attend
        obj = Attend_table(
            QUESTION=question,
            STUDENT=student,
            date=now.date(),
            time=now_time,
            mark=mark,
            solution=solution,
            # solving_time=solving_seconds,
        )
        obj.save()

        # ✅ Autism prediction
        if solving_seconds > 120 and mark == 0:
            prediction = "High risk"
        elif solving_seconds > 60 and mark <= 0.5:
            prediction = "Moderate risk"
        else:
            prediction = "Low risk"

        # ✅ Save Result
        result = Result(
            similarity_percent=similarity_percent,
            mark=mark,
            solving_time=solving_seconds,
            prediction=prediction,
            message=f"Similarity: {similarity_percent}%, Mark: {mark}, Prediction: {prediction}",
            ATTENDTABLE=obj
        )
        result.save()

        return JsonResponse({
            'status': 'ok',
            'similarity_percent': similarity_percent,
            'mark': mark,
            'solving_time': solving_seconds,
            'prediction': prediction,
            'message': f"Similarity: {similarity_percent}%, Mark: {mark}, Prediction: {prediction}"
        })

    except Exception as e:
        return JsonResponse({'status': 'error', 'message': str(e)})


def parent_changepassword(request):
    oldpassword = request.POST.get("old")
    newpassword = request.POST.get("new")
    lid = request.POST.get("lid")

    try:
        user = User.objects.get(id=lid)  # Fetch user by id
    except User.DoesNotExist:
        return JsonResponse({'status': 'no', 'message': 'User not found'})

    if check_password(oldpassword, user.password):
        user.set_password(newpassword)
        user.save()
        return JsonResponse({'status': 'ok'})
    else:
        return JsonResponse({'status': 'no', 'message': 'Incorrect old password'})





########################check
from django.http import JsonResponse
import datetime
import base64
import os
# import numpy as np

def user_check(request):
    photo = request.POST['photo']

    fs=FileSystemStorage()
    filename=fs.save(photo.name,photo)


    save_path = os.path.join(r"C:\Users\Acer\PycharmProjects\ADHD\media", filename)
    result = check("C:\\Users\\Acer\\PycharmProjects\\ADHD" + save_path)

    return JsonResponse({"status": "ok", "msg": result})





            #######################3


            # def user_check(request):
#     photo = request.POST['photo']
#
#     import datetime
#     import base64
#
#     date = datetime.datetime.now().strftime("%Y%m%d-%H%M%S")
#     a = base64.b64decode(photo)
#
#     fh = open(r"C:\Users\Acer\PycharmProjects\ADHD\media\\" + date + ".jpg", "wb")
#     path = "/media/" + date + ".jpg"
#     fh.write(a)
#     fh.close()
#
#     result=check("C:\\Users\\Acer\\PycharmProjects\\ADHD"+path)
#     return JsonResponse({"status": "ok",'msg':result})





def forgotpasswordflutter(request):
    email = request.POST['email']
    print(email,'eeeee')
    try:
        user = User.objects.get(email=email)
    except User.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'Email not found'})

    otp = random.randint(100000, 999999)
    PasswordResetOTP.objects.create(email=email, otp=otp)

    from ADHD import settings
    send_mail('Your Verification Code',
              f'Your verification code is {otp}',
              settings.EMAIL_HOST_USER,
              [email],
              fail_silently=False)
    return JsonResponse({'status': 'ok', 'message': 'OTP sent'})


def verifyOtpflutterPost(request):
    email = request.POST['email']
    entered_otp = request.POST['entered_otp']
    otp_obj = PasswordResetOTP.objects.filter(email=email).latest('created_at')
    if otp_obj.otp == entered_otp:
        return JsonResponse({'status': 'ok'})
    else:
        return JsonResponse({'status': 'error'})


def changePasswordflutter(request):
    email = request.POST['email']
    newpassword = request.POST['newPassword']
    confirmPassword = request.POST['confirmPassword']
    if newpassword == confirmPassword:
        try:
            user = User.objects.get(email=email)
            user.set_password(confirmPassword)
            user.save()
            return JsonResponse({'status': 'ok'})
        except User.DoesNotExist:
            return JsonResponse({'status': 'error', 'message': 'User not found'})
    else:
        return JsonResponse({'status': 'error', 'message': 'Passwords do not match'})