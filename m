Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991845;
	b=OAQsjqKPZGiga17kdohXabUaKnplH1y1gwhG6TSy4cvenTWGt3afrUEOk+KCZ/Q325o7
	 nHJEj3+O5k6nrYyvWnux2Fx9jUTViPnd2evfH/AzDk+XuG7H3NDCyiColAt/yvfT9jixd
	 VOdEGlbgFQjEuC5rCao1YuFCM3HWOYPjG9WGdcEqmXy6HSJOMyJwO2DW85AYOzKUGT6Cq
	 DmmIdgtxl5AQu8md41WVlAsn0lrK6S+qFHYBYl5KvI/HSe/L/U3RdkvdH0pSsRuAUU7YA
	 Tb9VC3Aajz1pY8cAiysDxgvt6CdvoIS2vMoBGbn6i0RYQJWF1KWARJ/7YYagvyem3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+Y8LaoxkTtJQsv8G+gbro1z0id9XZQJPWl3+jiCCdJg=;
	b=vu2VFyRqx4MwjclZ7jSssCTvTgO9ZhL9+7A4WHJzb1X38RbJ28V3Sbv2BMsIQS4q2OB0
	 1kZL4xZE6d4XfizUVgi3uXCZmemqw5gqetpTo0so0EUl1AjTrqWgZ76NPKKQcReV65h4k
	 5RxcyAERdr9/7bnFKIQV5KYq6+X0DALLbYYZoSsiKAicqRePrRjCF81B6CBprFUombGQi
	 PrkNzJA6PIZmIqN0lth+SSx/8mfWohd8f7f1WB63bcqD7cXHVz+oBLpLbd9quS2yi77yq
	 Gy9xV3GFdp3IPHSTQ7skJ7/BNcachuiDhR5uAvZOxEKvq6NP8m5f+Vo8h22jag1zGxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LJ9ozYo3;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95605606A31D;
	Fri, 11 Dec 2026 12:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95605606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LJ9ozYo3
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90CqB925650;
	Fri, 11 Dec 2026 12:24:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+Y8Lao
	xkTtJQsv8G+gbro1z0id9XZQJPWl3+jiCCdJg=; b=LJ9ozYo3ryjcF0vG9wd+Gm
	nbDC8NJ0Lnkj3pw85hqkA8nhCoc+lNDYwY/4pAx8jGgv/Jn8fYUZHfc1/O1aNl7b
	RewWtYUDteqV0VTF2yrhG0O93mRBYD7iEQU9FbS47DfG+7y+r2qZkExkiAOODSmE
	lIfGiDYmu+qoEo6ZB/hc7yVu4zRCEirTyV1halAvj2pvPhD6hycC5/osoE0415iV
	Io1HCLKe8B6kUwkBIaVlMg10JT3SLNYeQy2qnWi/xnfWaqpgjHiM2QOId+yGqG05
	oqySQyVD4QAZtPqKmLx9qP+L6NAIP2285PPbp4tMKQyCbJF15Jvy9LKzJo/GWWSQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4ey6y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 12:24:01 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nHfT3711281;
	Fri, 11 Dec 2026 12:24:00 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6jpmm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 12:24:00 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBCNx4o47907182
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 12:23:59 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34B0A5805A;
	Fri, 11 Dec 2026 12:23:59 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 357015805C;
	Fri, 11 Dec 2026 12:23:57 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 12:23:56 +0000 (GMT)
Date: Fri, 11 Dec 2026 13:23:54 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Christian Borntraeger <borntraeger@de.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, david@kernel.org,
        frankja@linux.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: Re: [PATCH v1 2/7] KVM: s390: Prevent removing memslots containing
 prefixes
Message-ID: <20261211132354.69d2055b@p-imbrenda>
In-Reply-To: <ee1e946d-9152-479c-ba2c-ffc912864d13@de.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
	<20261210165233.277957-3-imbrenda@linux.ibm.com>
	<ee1e946d-9152-479c-ba2c-ffc912864d13@de.ibm.com>
Organization: IBM
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX4NMUlkU7ONzk
 HMQFBmHeK7FCZnqHS5KJAjhxK1FwYUyCxqsCfcbGnt4a/mkWohP3zwYOceQ1bT2ASZ45tVL+v3C
 tAUCmHFOzAOKXMEO6WhO7mXMpVKvS9vtKkplbko382SYfdr2JYc+oU6mnsbw9lbhgHuYUIOqdoe
 c4TAs4F4XCB+WJbyKA0JKcWRg/wlxFQTB60gW/4TXMmL39RAtM2KQPS6n/aYJDAmy9mbrDjJPd0
 CugzNLXBDHC9afvHSpEOoCJYqLjjoWSfo/O/XdsK4QOY5HAg7GwgBWFaRmKaDLn6OV6QKQJrmUf
 WVZSh2e+UZF/FC+Ttu2QEEvWDq+484k5gayUMMdPlAUpXl+/mUJUICVWDeAK2LJ0xQFihYHhTQD
 iUY+KBb8juTbTUjVNsoYLY392r/Kdps+sMH2JHyF2YHJzYn5XjB9//JYGjyyt4LL/sEfKH/QixH
 cuZMNWUYapDP5bBszBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXwweLvHdl2z8I
 0oQfEgYn9ov7qf8ZpZU7SuanJhAY1EtmLj8DKK7Oa1Js1wVqBS0uyn2mOhZdQ3tDi6QUov33r4f
 201lj5QT/U4nWVm3ZrdmtQ3xT1TMBUc=
X-Proofpoint-GUID: rLqhX9f24fk70fMf5XXKnvKCrz7Yy_TF
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1beb61 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=wcyCswRFme-tgmpHxDIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: rLqhX9f24fk70fMf5XXKnvKCrz7Yy_TF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On Thu, 10 Dec 2026 21:06:19 +0100
Christian Borntraeger <borntraeger@de.ibm.com> wrote:

> Am 10.12.26 um 17:52 schrieb Claudio Imbrenda:
> > If a memslot contains the prefix of a vCPU, it should not be removed,
> > as the vCPU won't be able to run anymore, and the VM will crash.
> > 
> > Since most guests will set the prefix only once during the lifetime of
> > a vCPU, this check is enough to catch most erroneous attempts at
> > removing memslots containing prefixes.
> > 
> > The check is not perfect, and races are still possible, but extremely
> > unlikely. A memslot containing a prefix can only be removed if either
> > the guest or userspace do questionable things; any guest crashes or
> > hangs in those cases are deserved.
> > 
> > Fixes: b0c632db637d ("KVM: s390: arch backend for the kvm kernel module")
> > Cc: stable@vger.kernel.org # arch/s390/kvm/kvm-s390.c before 7.3
> > Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>  
> 
> could we maybe kick out everything out of SIE here and handle the prefix
> validity intercept during sie entry?

so, basically what patch4 does.

I will simply drop this patch
