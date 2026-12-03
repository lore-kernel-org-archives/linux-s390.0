Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312165;
	b=Frt0jVEci2vnF4ZR5YnSxweRIVZZzRhCd452Br17R7HzvyKhgc/Aulo88jynlkXX3WlV
	 C75eL1j22X5KNd5g73JtWFECGayv/lT1mZIAk0mP+HVgOBtwAcc6dZj6RAPtOyc5hFeWq
	 F0LYnPFlZPDLTI9Zkpmu1jzLkpS/OhvKYDSlM+tRwyMCiQvgrQS1kRW+pPChhYQSKXXLJ
	 MSj3xv5P5TCUBWc1rKRNgE8Rg9YznGWDGUZuJfO/ipjJhpbYNbgoGrmPYZt3tUW2INLmy
	 YWXxqOg4Rsi7hxyir+E2uK/F1u0EHZjjLBrFdISo0GRFaVq9Xey34zOouxbe5JTxQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312165;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dL+4cijlt7CWh8h/EemuneJx266VRykZmXAmzYNDBWA=;
	b=ON8recQgc1T6V6JJONnFe9M4yWe9hL2DlofDtwNlaxj5ITheO0oyynSojqKhieTrlDcO
	 WFNxjG7Zi3SrWby+pJmHi8/lgQHrjw6625i9ziNlABMy0lAXKPxX83U4rBFZenW6nzEuC
	 zwZGK0fnidjCdXsiSp1uaO7n5OdsphmsTXDHtuM04kjykbHS5A6IG4drz3f9NXUQ0hRtn
	 s3xKo/VoFd/u7xKqInqt/yAMxTqo9Tq8CFD8EosnaOoPyOf2K/d5qmuMYGyu119pLZuNe
	 wSe0G5OeNqOgxkKvWYr7xHyBeapFRaWTVGoUSppS/UFBGi621h7BXm8lYOg8oCjLLnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dZLUw08t;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ECE606A322
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 15:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49ECE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dZLUw08t
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4Xpu3856689
	for <linux-s390@vger.kernel.org>; Thu, 3 Dec 2026 15:36:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=dL+4cijlt7CWh8h/EemuneJx266VRy
	kZmXAmzYNDBWA=; b=dZLUw08tTYJl6iIQVExcnw89zwLR2mbvom5+NVZAnYUBIz
	EScbOqd/v/h9oQ1yW3IOvQA0QyVsQ3fDY8/mXxAgtGKSeClBGrnPHUs0gWD8+bP8
	LEUiBKJjPPJmIx3re8O8zBaf+jKJH2us8G8xa0XFqg+Fr65LL8UnpAKu5VrKrBQy
	PSbpttSl6CjHu84vydB5NyV9LnW2rAnmTRJ2dh2O6Bq9U6AjTEnxLxKdaVkyjhCJ
	gp5LNxPX5bPyO6IhttcH7u6uyS2Zec/vmBPsnldUnI/zPPqGzUaVZbBGYcJ+7a81
	kTfWrMu6TWW1MCRR/saClvbCQsbzrpWYgwWlP3ZA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf47qab-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 15:36:04 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4RP5604189
	for <linux-s390@vger.kernel.org>; Thu, 3 Dec 2026 15:36:03 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1hbrn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 15:36:03 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3FZxcU49676760
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 15:35:59 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ABB652005A;
	Thu,  3 Dec 2026 15:35:59 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F4112004E;
	Thu,  3 Dec 2026 15:35:59 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 15:35:59 +0000 (GMT)
Date: Thu, 3 Dec 2026 16:35:58 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Alexander Egorenkov <egorenar@linux.ibm.com>
Cc: oberpar@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: Re: [PATCH v8 0/5] s390/sclp: Misc fixes
Message-ID: <07b0ad04-2b3e-4860-aef3-ea200bbbbda7-agordeev@linux.ibm.com>
References: <20261110113047.238367-1-egorenar@linux.ibm.com>
 <20261130073628.446638Abe-agordeev@linux.ibm.com>
 <87pkvivdjh.fsf@li-0ccc18cc-2c67-11b2-a85c-a193851e4c5d.ibm.com>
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
In-Reply-To: <87pkvivdjh.fsf@li-0ccc18cc-2c67-11b2-a85c-a193851e4c5d.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXyttNqiZ2aBGC
 6HkiGXOsICAoLcxzYIuTG17m/xU/cpcqenZTQNbAJ4ZSr6lJTaQuSZhKDpSgH8bbXs4gbyJFhf6
 q9WX5REJU+g+ruFHaX9/6o3JPpEvOoo=
X-Proofpoint-ORIG-GUID: O5iB9WFxegRs1RY21n_zE-7QGo95t9Go
X-Proofpoint-GUID: O5iB9WFxegRs1RY21n_zE-7QGo95t9Go
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b118c64 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=sH93Mn1r2oY1in1qDvYA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXwsdH0A1r0q6J
 bsRpk/Ot2HZRib/qHSGeOwjaGik/TCgBElsEVbgdkcA3Wx6PBxMc0gXPD3K1JlZjMTR6p5JEWpc
 RYY10sMEPO8uD/ifrCA5fUFJ+MINjYVPM6MX3MzXnqR9fDN13bVQNF5Ehgy8IzdcAXzYSKn6wVG
 rsEzM2Ykk9vcnbG6qgy3ZCJjdbwN1+L5IQxgUTlMbsrXuPVz+RAGQsO8gACc4Xjw+cwBoqG4YyS
 jQ6ULIaKY4fu/Zz1CImEkIfRfArke01atgKZ+M3pWyGZlD4J99L49d4kV2SeEI7WuF8ep3AkNEY
 T+sIHnhDNEzE7siOB/FWQ3xxaf2zk3j8QeT9/t6JJIkvajUGmX47HBbvdBwP4zubfQeyxcCYqNQ
 yM5KBISeKGppo1YNr5lL+DeLj1GGatU2OYgT4d2fIKSPf0inGdg6UB66xzTwGKJOgKgs6FfuQH2
 6q1LR66iwdho97Laoyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030062

On Thu, Dec 03, 2026 at 11:55:46AM +0100, Alexander Egorenkov wrote:
> > Could you please fix checkpatch CHECKs in patches 2 and 4
> > and also align backslashes '\' similarily to other macros
> > in patch 2?
> 
> I fixed backslash alignments and most CHECKS findings
> but these ones are hard/impossible to fix like the ones in include/linux/list.h
> 
> ----------------------------------------------------------------------
> Commit bfa5867f5f93 ("s390/sclp: Introduce macro sclp_gds_for_each()")
> ----------------------------------------------------------------------
> CHECK: Macro argument reuse 'v' - possible side-effects?
> #38: FILE: drivers/s390/char/sclp.h:363:
> +#define sclp_gds_for_each(v, n, start, end)						\
> +	for ((n) = (void *)(end) - (void *)(start), (v) = (typeof(v))(start);		\
> +	     (n) >= sizeof(*(v)) && (v)->length >= sizeof(*(v)) && (v)->length <= (n);	\
> +	     (n) -= (v)->length, (v) = (void *)(v) + (v)->length)
> 
> 
> Here the side-effect of updating v is intentional because it is the loop
> variable and its change must be visible to the loop instructions. Please
> see where the macro is used.
> 
> 
> 
> 
> CHECK: Macro argument reuse 'n' - possible side-effects?
> #38: FILE: drivers/s390/char/sclp.h:363:
> +#define sclp_gds_for_each(v, n, start, end)						\
> +	for ((n) = (void *)(end) - (void *)(start), (v) = (typeof(v))(start);		\
> +	     (n) >= sizeof(*(v)) && (v)->length >= sizeof(*(v)) && (v)->length <= (n);	\
> +	     (n) -= (v)->length, (v) = (void *)(v) + (v)->length)
> 
> Here is the side-effect also intentional, n is used to track number of
> bytes left to read. Unfortunately, it is not possible to use a loop-local
> variable here because v is of different type. 
> 
> 
> 
> CHECK: Macro argument reuse 'start' - possible side-effects?
> #38: FILE: drivers/s390/char/sclp.h:363:
> +#define sclp_gds_for_each(v, n, start, end)						\
> +	for ((n) = (void *)(end) - (void *)(start), (v) = (typeof(v))(start);		\
> +	     (n) >= sizeof(*(v)) && (v)->length >= sizeof(*(v)) && (v)->length <= (n);	\
> +	     (n) -= (v)->length, (v) = (void *)(v) + (v)->length)
> 
> 
> Here i'm confused because start is used only to initialize the
> variables n and v.

But it occurs twice, so I think that is the reason.
Thanks for the clarifications, Alexander!

The CHECKs are fixed and the seires is applied.
