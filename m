Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256556;
	b=gexJNT+nhrYDfSsI8i4R2WZs7RolYJrVStMzSaOqxdNAAAnakWW3vsrKdWDbR6C9pdyp
	 Wqr0UQqmHSffGvdwP4xqn9hD7jtk4M7VKTZb+HrZYiC1QnOkH6vb9p6LhqdTLzSb5Fk5i
	 O6woydyum8vkhu6++5EdmfuZ6BZEELhmNB/7ICPornXW/er1XOSGKoO1b0N3XdzAuN+no
	 9FyxMXAWn55cW2D6Hvx8gZ5gJbXUexr4ag6dHc62IFfJfJJ3X+RUdKuMPkT9//7C2nQHH
	 UsEGUYFprsTSfXVGdZLsUrzmp3AmxvFKN0zQbU0VgBF9rOgf5nj/44g7rPBwqeQvjBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4lZCe4tuh92/bwm2Qwerr1D8HKcN+Yy+9mntk+CjEpg=;
	b=WBkLItK3ImtXDcyT7j7z1+zRR4QdjmnWGsTTVqjgF5o1FAWGBeverMIoKGouzmRZK+0D
	 v5fZN+DS9qOtdQfTSDQBViigmTx3uFiz57sCgnybidaXelt1AigGx9bsC1hTTp9MAEt2M
	 OQnFQKpY9rIYFmEX1tQdR2S507iZ7Jg2WJS0cVbII2zbh/kz4Q8J9GnznuA3lAEnB56xD
	 UGqu7AvtWG+naVOdFiMOmvmevq6GYOBI5QbnHBIXjsMxSwcS3Y3KuEILm/uWWMvFNXMUb
	 vTjU13R8ao5PgDqh3+V7+qj9QOvenwcJ1HlXB6YC39h9IEsZ74e6cooJufX+wqyPIKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W4Mqf4Up;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF211606A31D;
	Mon, 14 Dec 2026 13:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF211606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W4Mqf4Up
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUBc21612951;
	Mon, 14 Dec 2026 13:55:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=4lZCe4
	tuh92/bwm2Qwerr1D8HKcN+Yy+9mntk+CjEpg=; b=W4Mqf4UpsTUXsU6Ujt2MBv
	Bs317sbpQCn4uurFsfToLRkf+wm3binoNMvAZ/Y3KWMdvIdpueR/1YlfN7TM/eCn
	2TcJh6VMnkOrrPT2EmAiLrlDIAe+/HpPt+QX1kAjTdd7GCTDUzCJiPAzDlUxvMl/
	56aVuFP8XNWDRvcyg1MkSZyFkM3mR6EQrxUl5H/5nyRe5Uhgg5bWBPklWM3y6kfk
	ngHH8MkW90o1f3Eg0BBBvLIToB4MElvBwsnfD8zWQzUHxfQaJ3J2TxMH9hlwUno1
	om8y8i+zgb+GcQUXFBP6jQHKCO86a1u/uYsutC5+oKCJfGiucVri0hRQdA22pTog
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpdy24-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:55:53 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDnP98976238;
	Mon, 14 Dec 2026 13:55:52 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ycuw8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:55:52 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEDtpbc20578850
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:55:51 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1CEC15805A;
	Mon, 14 Dec 2026 13:55:51 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AFE005805E;
	Mon, 14 Dec 2026 13:55:49 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:55:49 +0000 (GMT)
Message-ID: <63dca51b-f11d-4871-8356-fb9cc51771fc@de.ibm.com>
Date: Mon, 14 Dec 2026 14:55:48 +0100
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
Subject: Re: [PATCH v2 4/6] KVM: s390: Fix NULL ptr dereferences in case of
 gisa race
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com,
        schlameuss@linux.ibm.com
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
 <20261211141911.286908-5-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261211141911.286908-5-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: KfS5S1j783fqheBpeV49xoOSyduLnamH
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1ff569 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ifM0OkSdmPaVVU1KXKUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX2ZYvo9nUuN1+
 uBqfJnUPpPWFoo0Gg0DE7XMMMU2JaAUtdS4fv5fJPkHVj2Wu7VuqK+cBAIiwH8KA97Ou861Fngq
 abPX+9ShKZ9BfFx7cXWlP5EuTBawLN0=
X-Proofpoint-ORIG-GUID: KfS5S1j783fqheBpeV49xoOSyduLnamH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX6dHQUip1pm1/
 NWXttMSPB/bpZX5daCUl1H5Sibr9uOtHBP7J46jgSu4wf1wVnyvMCMxMLyl4TAHzcS/XnweMmtm
 RPiWfiwAJ2NAL+7T28OOs6qiVx7+tKWBglYV6lRfUzchFihpF92Rb5MeT7UpWI6pLNH1M/2mmPa
 NzcARlAJEf3yn6bT3hyX/KoVGtKYKxEp+oFgFkTj6oc+T/wEi5ezoQek7ILseI7ySFwq5kb5xSF
 hmq0z1P3vSjYHMaZeX8NVpFlOAgEOYyxsPTc3Wr76oa7K7azP7GB4wU1eYkl7krrSd/h6aGSh+6
 frux2OOpNi/1rAtMowcL8f8DcX6cqx0e2cAjc+BnVcS0Vp7x1ztiP6LC9RocfbOfQ6w3enw1Ars
 1eUnbyj7iTouevMXWonECQ+jgcPQ/KamjIIzOqIXT23kxvEZVwMVwCGfroeq6TM5yaJUTHeW/Rt
 iXrJHwhwXy8YnAudS2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

Am 11.12.26 um 15:19 schrieb Claudio Imbrenda:
> When kvm_s390_gisa_disable() runs, it sets gi->origin to NULL. In
> several place there are checks for NULL, but only at the beginning, and
> no other locking exists to prevent the pointer from becoming NULL and
> being dereferenced later on.
> 
> Read gi->origin only once at the beginning, and use the cached value
> throughout the functions. This prevents the NULL pointer dereference.
> The memory pointed to by the cached pointer will not be freed anyway.
> 
> Opportunistically fix a minor case of UB in get_top_gisa_isc().
> 
> Fixes: ee6a569d3bf6 ("KVM: s390: pv: make use of ultravisor AIV support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>



