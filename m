Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299001;
	b=Zyt+SAfx/ZySlsvXA/ZgDL3bqI+mv149MNAtKtXShfw028JdTVK3/63QBS0XXrbLyKVT
	 n6KE3LLOjIfjQu5OxT+Ui1sGlYQvXAJZ6HwNFA3EzqS7WxY1lah+/wiXGbzzIzM8zx3kl
	 /0/LAj/gpvHyb0c7WT4LdlFkScSeXoekPNsIGAwn1eY/o9/ybu51LTk/e9O9+Ayavf4nL
	 +Cpg6gvKCE+pzIyLBvyHOw+APq5DL+0so852BsxKtKS+fbG2f4Cre22FbHgscXa6u3x/v
	 FToKimkQB7CjATU8Xk7bFhcAkDK+GG0Qf1keZPw71VtgbpnxiDIK5Ma+2CHKt0dJMcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vz0vxynpJIPMHGNPZmKI786ZEDjfSKf8vv8lHVpili8=;
	b=xmd7bU1GOiK2Up6h/YluekhPhrhPcbPZ9djwKjGC25a/YGkCCKy+l4ZcWWh8uuEq7P3O
	 iJZk1RjhQAMusBMEfDXqAUGzJg8Ns4F7gDqWQjyFDqzj91yoUBOP0Wn7ypY6DMhnwSGUw
	 +/Ce2Dx/1CVAby9myKVXM+nZ+eXRy3Ngs1UmvT3Rq9nS58kxgxbuJe9Y0U+jJJs38kP3A
	 44Mt2Fd8WDJJD7NWxsL1j2sx3COwjAmDdlgOdvOMote23zvu27gKWHoq2/JBMtUHQzO5V
	 oT4KmyZl5QuTb74ZglZWJcP84CMYeooybV04TOjfKI/2aA+7YCqEf6OjIC9zRoMuQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Vu4AA8HD;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB71606A322;
	Thu,  3 Dec 2026 11:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB71606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Vu4AA8HD
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYk851893495;
	Thu, 3 Dec 2026 11:56:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=vz0vxy
	npJIPMHGNPZmKI786ZEDjfSKf8vv8lHVpili8=; b=Vu4AA8HDdGAwFu4SewQ/El
	YvZbuhTjSjH7rDGnamB+AQRLjBDA+/+57Kdf9HUJ5RnUN+QrAe8IB5MMdZJ6M58J
	ogjkrsSKNhOkEiv4zm8QtxjA69g0S+UV63qXSl2CXLnAwD55TUxDPj8y1asYlDx9
	D8p2XtDnueZbBlRX4kiitNRanz8+9Y3Fv6czohilI0aHIocD35pGFf1Ujhhqn7M3
	IxCrm9PBZ4Qui1Z1Aoa9SpKxQXB/ombW+XObvohuvhSwLjjSEI7y+mHm+bQLpeps
	sM/G2ER2EFwJG387HfB2anBviV3EHe1BosIbxaoAgALhs6M5c1641ryQaZMIhS6g
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchxshb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:56:37 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJEOr289225;
	Thu, 3 Dec 2026 11:56:37 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1gm3d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:56:37 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3BuXYD50200936
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 11:56:33 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 52A2B2004E;
	Thu,  3 Dec 2026 11:56:33 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DB10C2004B;
	Thu,  3 Dec 2026 11:56:32 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 11:56:32 +0000 (GMT)
Message-ID: <0fa1a3b2-4102-41d7-8404-c51582af1834@linux.ibm.com>
Date: Thu, 3 Dec 2026 12:56:32 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] s390/uvdevice: Fix typos
To: Timo Keller <tkeller@linux.ibm.com>,
        Janosch Frank
 <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Christoph Schlameuss <schlameuss@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, stable@vger.kernel.org
References: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX4Dk1+WsIFWLY
 USLi2mtkVv7aqY+QrjjEP8n55jAjpAGXQjpeOvY9w3oIjAvUMLfmbqtoFC4+ZIyL9Z+HIlaT4O7
 AIrugTcGLc7JyWmFMdI/Hg2MdY+apy4kswmvFcCOKGME2ZPuOb5VfCkMTfgYZS3QnVSYhsNg8M4
 JFHRhd4JeUv+0c2onr3Hk+Qnnp0z8iwSsiEiOb+8QGcfcFOnGUVbmJOZKRB1a+m87fpHGSMu77T
 s+ESDkUpe6H2I2AtbWZJYO2MIZgUcMAHj4ua5FjSZHjeTabmYg429BRVBUFjq4dfqqZ+DbbTOy2
 FElGjvcUw+7NjHlTRX6VJ95/4M6QaMf4uqiJumILk2HWMDpl2AyRHhuLt4CbKLcqIqTUX0JlCQd
 g0/9zU0n96sraE/eBFdD+OsVZXK2ruF06tfD2EugcXiDX1KEC4Aamwai69UEK6IPqTE8Xf1DI3s
 5jtfrtQZ+JciKkdHioQ==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b1158f5 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=_qLU6l25BG9bupwblJYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ONXXkrrZE5QDevr4lkmIJg6cvoGcY8lo
X-Proofpoint-GUID: ONXXkrrZE5QDevr4lkmIJg6cvoGcY8lo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfXw8h2541qfq2b
 risdf8NZg+mLUt+fCSoa0jSgdG7w06OEl1n/R0eiWyhNsAaRfHVn54JxnQdVDizaWKm2im4hR3y
 bf9OVsMQBPwpYU9enR6AzOZC84ZqYO8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046

Am 03.12.26 um 10:02 schrieb Timo Keller:
> UVIO_SUPP_UDEV_INFO referred to UVIO_IOCTL_UDEV_INFO_NR, which does not
> exist. Rename it to the existing UVIO_IOCTL_UVDEV_INFO_NR.
> 
> UVIO_IOCTL_RETR_SECRET_NR wrongly referred to BIT_UVC_CMD_RETR_ATTEST.
> Rename it to BIT_UVC_CMD_RETR_SECRET.
> 
> Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
Timo,

the subject line for the cover letter is not ideal.
Yes, those are typos, but the effect is more severe.
The word typo can result in your patches being sorted in the
"not so important" bucket.

Maybe Fix wrong definitions or so the next time

