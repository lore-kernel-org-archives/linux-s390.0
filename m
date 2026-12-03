Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290608;
	b=NmFsEX6LJ364x0S+VyBZKU44E7j2tjJOx5pHX/umv1FKKcL+X0henWgNGH1VdVHTZTcE
	 8PJNGrT3udwSIjVWIlym5tvRBAzqtW0Mt6fvsm/1rKwHm7oWy/tmH84+m/eBriyEv8oA+
	 5J4OUsYiNPyvnlkeD2uqemQ7elS+6BdtG/QbMwGkPHAhnRM6a5NrIaoVGcZrgL3vEpArj
	 6CX2HPSyHt2SoeFihd8+r0dVh4OLam/D4Dht0lqOpAjzHHlyr51Bbmjvx9Q1btH38LfVN
	 8aqY316wkcrlrGZLxaYHAuoXQ1vh58AQCRCh4cM4qtQrygOmzXQPiVX+8fS0+kbdhUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ddqThFo3Ch0cIdaZpmgubRmGzahfhpB6brgPyZTqMCU=;
	b=FBYvF98AjY5/Y72H/WOlGBkeG5MhaWtSSvP9rmzuoUKf7Ghd70ZdUQgUSnGx6sZhWUr4
	 zG09ScNWr7aW7+mKqJ3R/YCiLh3ZergvuXdEwWTk8pjn5HE21Y3lVf4h0qIfYErVZrW9F
	 w8cxwgqXlq9BSx6mpJBq71F+nWQ2tfjWKJCfAqrdd3WTgxfY9HMus0iAWzXCfy8INqldh
	 w5Yn/QrTVd+uYS8aFNlOHzo9JCHoVqo23mZtBDzIjPNt2dFJUKPxxunJFaQ9oo1+n6Nj/
	 o6GO8ZJ309qknNWCoVEUssmClCCEquNa+EhtvicZjsKba5u7BoS6XWstOjqm5kXzCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c4U+eXdh;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCF8606A322;
	Thu,  3 Dec 2026 09:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c4U+eXdh
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374mql1463995;
	Thu, 3 Dec 2026 09:36:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ddqThFo3Ch0cIdaZpmgubRmGzahfhp
	B6brgPyZTqMCU=; b=c4U+eXdhOHt7TS0TqN5RfYUAjm8kM/p1Ud0J7l7FXpiYhm
	wUEh+ro1y94ZymwWpKnrkPBdpk1HW4aGHyGDJgPSRD6M7anryAOKl/G4sAWa7M9t
	+XVAS7uRuYr5SGGO61jYdmG7Z42Y3+SUgqOngz8G/Dn0kcTRQRboPTG+w8c/yeZ1
	SclqIkPN1gJXDYnLSmMRjzxvSsURQ2lgBXdBjwvfeyuclb/ARv7knHsZiwm9cf4q
	PBb/kCOJjOGjgNb12ryAm5wWtJNvpZbWP01MnvMiLfchrseFM8ksXtMKs/4/825F
	54jxPr7QddozDT8q1PgzgJr8/Ar86nYAGjhqrA8g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchxa5y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:36:42 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36nElc1550809;
	Thu, 3 Dec 2026 09:36:42 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0p5r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:36:42 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B39acmw45809964
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 09:36:38 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 322DD2006C;
	Thu,  3 Dec 2026 09:36:38 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 00F3C2006A;
	Thu,  3 Dec 2026 09:36:38 +0000 (GMT)
Received: from osiris (unknown [9.68.29.29])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 09:36:37 +0000 (GMT)
Date: Thu, 3 Dec 2026 10:36:36 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Timo Keller <tkeller@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christoph Schlameuss <schlameuss@linux.ibm.com>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] s390/uvdevice: Fix UVC bit for retrieve secret ioctl
Message-ID: <20261203093636.12992-A-seiden@linux.ibm.com>
References: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
 <20261203-uv-fixes-v1-1-3c605396591e@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-uv-fixes-v1-1-3c605396591e@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX7DwXzH9kX1LX
 kb4LkOHXSUW5XdCAUtpG/kqNcO33Lv/usnH6vQh+UgMNeJW7IZcNWc8iSNj8RgcrymRLT5aGdU3
 KRWVgh04rZySc1A8FDfuWMrQvOCCpGNsFIntOHZYJPP97rsl/TYuCoVTmZzERuALsai2gWJwgU+
 nwFB7hg4ex8BzzAmbjN5WY00kemMmzSTucT3ORxQWhbZuEn079e5N1+CtOlM0iIIUHJdIa88tz+
 1QfyA8i6lo8oR04Xot1ZrM6CWQPfnmVZ/CuBPlA4jpyOmAkBn0jgkCNtW3mcFL8EKB+76IXkC7j
 PeEtV4Ju1+LTiZ6KQt73xIiZWnyQUH9/HaDmLAfFnjoGT+f2FGF7J0d2tfeFKSApI/4sTcjIzY5
 HheAEGRzNVyPFJtGU9+uTRq5nwDDChzbmH248FkWDorVTSijHt6hRO27vJsR0CaWGMABu6XQAf2
 zL7vmbYEPqZngRrA9Pg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b11382a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=4pmMG7ARP8d3rSDJuKwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: NjKjG0_rxqEinOpZI_Id6NlPp6MQsRNP
X-Proofpoint-GUID: NjKjG0_rxqEinOpZI_Id6NlPp6MQsRNP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX8Ye7dTlZDWJ7
 vDlUjiV4FSTg47UTtCt/TMDrL3EEu56MQhzqpIjs7KwuyBgOPqJ0S5qe5Yxko75E97RyxWgbngd
 ykdUQ0TutnOKPk4WcEU6V3ydgCguTDc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030038

On Thu, Dec 03, 2026 at 10:02:42AM +0100, Timo Keller wrote:
> The retrieve secret ioctl is mapped to the retrieve attestation
> measurement UVC bit instead of the retrieve secret UVC bit. As a result,
> supp_uv_cmds reported by the info ioctl shows the retrieve secret ioctl
> as supported by the Ultravisor based on the availability of the
> attestation UVC, not the retrieve secret UVC.
> 
> Use BIT_UVC_CMD_RETR_SECRET.
> 
> Fixes: 99961593e364 ("s390/uvdevice: Add Retrieve Secret IOCTL")
> Cc: <stable@vger.kernel.org> # 6.13+
> Signed-off-by: Timo Keller <tkeller@linux.ibm.com>

Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>

Thank you for fixing this.

