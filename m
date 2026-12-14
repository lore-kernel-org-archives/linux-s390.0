Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258031;
	b=lOQLe2zPV6tMLEOY5beW5hdNP/gKxuplqSBeczVa28ioRROH4eZ0N7MQnoeTPbKycKzw
	 tkbkbLureg+Nub62ULRn59vaBpXf4Kqz34s6wUhfD1xh9Adfyy4ZoYNJp0kZvRXJRvb/Y
	 Od2/9YA1UjKw0SZzMPsWjv+RMKI1p41oo3ANAQTloRqVbfE3f7UCmFXMH39ZWTTw8PLf7
	 mOtAwZb4TlosRz9Jgz0SmVl64A9p/62qRVTaSBF2vWQ86IV3sICh+RL6jiaCAnS8sJ8vq
	 WeAPlyT+TLpA+5mMArCWM4x6Olu87ZkR5voNUsJdEpXH+CRTTI0f6trsyBaCbHHOH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yrRe/yFnvYg8yjW5g2n1ZZTYebaELgpp7qAN0MrDXYs=;
	b=kWRdnevQQT5LLfFM9HfkvcSx+6FOEbxnkOt0vDV0midtgteX0cuEsNC44P9LJcioqb15
	 xk+KjR7DqWN6lGSDSuGYmP4yXTvGwdkhVbekJxJhbsrDPc7oosvOy70SOKbn8rgaFILE6
	 gZuhQuTqge6uhBv7pMkac2SS9Eo2FL0+fA0TcdjUh4l565rinB5HbARfGk5aCWMwn5als
	 N5gdnAqkhh5m5nySGNpmavGZWp2k5b86WGSlD4suPPVIjtzeJ0FFQ8Eb43Quu+ygk5EBV
	 m4Z1+IW2nHFmZdRO2uB/gCrnvDuC228jvXYzSc3wFLJvN1Jv/CrQPCPmArJrbVOJ5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OpnNAAwZ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFDC606A31D;
	Mon, 14 Dec 2026 14:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OpnNAAwZ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEE0TtB111796;
	Mon, 14 Dec 2026 14:20:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=yrRe/y
	FnvYg8yjW5g2n1ZZTYebaELgpp7qAN0MrDXYs=; b=OpnNAAwZ+Myg/Fj9hKk3tm
	jVX7H6vR+zvSHBQS2AsF6GTZsYctUhGBtgfHyjcn9ntEryFPK+Pf4LbnkvNAcsWV
	WSvpMUONCCtpDQGI0Ay+pjcRnQa65W1cqOchDB+eJlmqe8gK4Qd0LSlNn7L5Ex6k
	rRaC8RyYM6LWVmaTIyngYCI23DY2NP+YpvHwKzOLZ/zWy+B04USlq4qFcVLAvh9c
	vHTlhM5pCxdqsi5Vw3qvr1cnuLqWZquv6IgZgvR69L1H3h42Crv50GjT6mg8YMBZ
	ySN/KsGrOCSW+++CT9RmNJPULtOHqw2kMGBRyzCdt5FsTQRlVckzwNe7jklqr5Lg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem9m5j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 14:20:30 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDnJTN976187;
	Mon, 14 Dec 2026 14:20:29 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ycxpf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 14:20:29 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEEKRPZ60948740
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 14:20:27 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C3A8B5805E;
	Mon, 14 Dec 2026 14:20:27 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 45BBB58059;
	Mon, 14 Dec 2026 14:20:26 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 14:20:26 +0000 (GMT)
Message-ID: <eccf5503-0226-41a6-95ce-ed9ea4e780e7@linux.ibm.com>
Date: Mon, 14 Dec 2026 15:20:25 +0100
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
Subject: Re: [PATCH v2 3/6] KVM: s390: Properly unmap prefixes when moving or
 deleting memslots
To: sashiko-reviews@lists.linux.dev,
        Claudio Imbrenda
 <imbrenda@linux.ibm.com>, kvm@vger.kernel.org,
        Janosch Frank <frankja@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
 <20261211141911.286908-4-imbrenda@linux.ibm.com>
 <sashiko-outbox-263729@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <sashiko-outbox-263729@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX/1rcS6HHvo9z
 LgwwQdzeWSLQCkgKncUP8cVss8JskPN1zecKTOig2e8akZKCZafqX5228iWSytrlOI5lTSohluT
 CVYsx6i57gMYSPLredHVWwMhkjOpog4=
X-Proofpoint-GUID: JmOlTWN2GyVQ5dvUh8Rfp41R6bSkT_Fc
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1ffb2e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=tUgiliggux35BxyWyyYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: JmOlTWN2GyVQ5dvUh8Rfp41R6bSkT_Fc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX/rWY6DBXhwwo
 Klk30lc9YJ/wQLK6ad3PhSgjb1s195d7m78zINcX9AVPTMJ1v1sa1XkNOACwEyCF1jb14NwuIIB
 VTYuRnrL3TCELPf13lqgx6DQM0IlNxEbkvyfYo8p8z6eUd51fVi/ixe5j7sjgYKBd8nX7vrfzxU
 FqSH/qVBPxsfUWFzR01rHdSf4jKKH3qfQxqOh0mxh1Au2/O8G2/bg2IRU6ssVlnAfSlJV2fXusS
 OPAYJTDbqqSjJ1FGL/Q+JtX2lp8Vb0udAREgL9U8scXIPl6VQexCwumb8EBOUW0AONx4da0iVjD
 gmBzXorMks9Q4tKy1rE08i9r9U6yT5oyzKkvGQjtiWkg0lklTCz6tT4cU6YMxcneo8pSscBHUeV
 AUyKPbrSw8iUEY6/xcDXJTwvJRYmg2tt9PhS2HtjK36qdKMr5UxshLI0gxZ5z2hIbOWaYD+ab19
 1Kdmdgjf8+AW2zkOKuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140055

Am 11.12.26 um 15:48 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: s390: premature prefix refresh causes KVM_RUN -EFAULT on
>    KVM_MR_MOVE

looks valid. Can we maybe do somehting like  x86 kvm_mmu_faultin_pfn() and
retry on KVM_MEMSLOT_INVALID? Probably too late for 7.4.


