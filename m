Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027029;
	b=onEzuXpo+BUw6CPTgzuMLnEb6MzMx2yG26iZ5AUWn74EcofEY/DYiYBL1hA8XTNaVDYu
	 qKRNDeIzEujT743LgdYmWzG3gaGpJDolvV/JrePMM0FtRM5wnwm+vtKobkSpUdVVSY+yJ
	 AShQ8VXZrewzxwnjGmbvE6CtIevMILW//3xkkf+7fYT4aq84nRnyWV5wvXqUopd6o+owD
	 NMEzfnjRyvh1cLHG6AZV+1RVzmqD5VLYkD2ZqgarEYflIiCLf/wht6BKr4kK2Z8bJ1OGa
	 6qQFOqfZu0tEnYOEvDQ+2tIosiEApJMR3kAkV2lWUtK+LudBja166iCkcK+XnZEfPew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QeU38narWbFgFPEw7UTNDshF/oZYSZlde44dL4AD/d8=;
	b=Wji0ilYQFDH/RPodf9XvrhkyKEUsUpOs2+LPR4KSv+fKgHC07ipiKw/VCAcK5wSd3Oqg
	 AlIajHDs9sKnq/KQEJGB690nYx+P+yoW0g/KNlIzbnwQfYrQ4AOCxQ2mPx/Tv7e8ePIXZ
	 LdY4SdHGZ0OdYImNHhhlrQE7FKUdqiBEoggqgAq3Dk//DRRI78mdsIrGxbzTvajBJssDu
	 jh9Yf37xK7OCHGjxryvpQPRZsAbUffxVGIwQ5y+Sb6TGMlIKsvGbXKy8UV5VzcJP9MgFZ
	 +YNVk0MZBpmz0B/yhyoSGYcIYoNXVho2M8ZSkrcEkNf4V+C5b4rybkKPWyekTsFUqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ktFpRlRF;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1359D606A320;
	Mon, 30 Nov 2026 08:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1359D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ktFpRlRF
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Z3Io691288;
	Mon, 30 Nov 2026 08:23:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=QeU38n
	arWbFgFPEw7UTNDshF/oZYSZlde44dL4AD/d8=; b=ktFpRlRFaQy1fVVgk1oONV
	PWtIC6LzMrZmypN3KfWMzjjQXF2s8VPp9L3KcpAMAsJIVttiLorHJ46WOaZtiWfR
	GK2bvvFavqbjwpFJKdxuOtWnI6NqLHsiX09A7YuJjPBtU5xwz3C7aZXmeTSfeII3
	wQvG/SSPCN9g0TwFSsvX/bx8Co4efw7CESvJABnyX+Ho5x32LnYPhvTZar26iRpp
	s/M5mbjsuR/sydgMdLGORxLQmadSVsBTn97FxYNPqKYJcm/woLVh7Y2xr07/j3Hf
	ndRdTgkuKxvrY1dpqw5KaiOmdHEgWYTFc68wR6UVHIzeA0cXsotByHbhUN/7Eq3w
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmsxv53-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 08:23:42 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5JHYj3769427;
	Mon, 30 Nov 2026 08:23:41 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byxuw4s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 08:23:41 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU8NbcK48955722
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 08:23:37 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A9DCC20043;
	Mon, 30 Nov 2026 08:23:37 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 58EF620040;
	Mon, 30 Nov 2026 08:23:37 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 08:23:37 +0000 (GMT)
Message-ID: <5911108a-6fec-4c78-b348-2e48758f42c2@de.ibm.com>
Date: Mon, 30 Nov 2026 09:23:37 +0100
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
Subject: Re: [PATCH v1 02/12] KVM: s390: Fix potential leak in
 kvm_s390_get_io_int()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, schlameuss@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261127150411.221072-1-imbrenda@linux.ibm.com>
 <20261127150411.221072-3-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261127150411.221072-3-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 4vCfWaLvFQidBJGQlKztOO01Nbm7_Xt2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX2OtnE3ryYOSY
 fs0W8ZvJxjykqGGJiRcKTHu54fiDFmVS742gIU2DjsdrEc6UhvN53Qu8AIYsSd3IgG5mDOmf+Po
 z3kodD9QvX5KQNCSLTY/15U1i4fxA9Ts5U8Y2RQ1Nc+l0jYcCCDI/0NieFhNfAKfan9+3TTEjpn
 qsjrDS1vu6NKyju5+bBYjx+FecHpbgOPtB0tY6b14nHeebU2iuiLNNxYgaZyU78Lj1h8atJRbtF
 pv2IomdJQ7bXAXIiIHNDRRLOlEZgZtjZ5PCqvBDnmYbk7ETABysVqyn7mlJiisH/scXXWBYVIHj
 J5w2l09sLlG4Ta2L/qTNfyLMYkg2oCNqPVIzunHgZUql9C1jMUHyqDDqaLlYmrdEIXMAVtWGT43
 1AQlzBPIkdSak6QzrOW+HW0XgnprwICHaVr02u9z5NXtQ1dgQK2WG0k8Q5Qlfk3lwSoqF4XG8/d
 bi6vNkfm7Vre2wjvL0Q==
X-Proofpoint-GUID: 4vCfWaLvFQidBJGQlKztOO01Nbm7_Xt2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXzD6JNzsO3zjW
 IHxZzb/EcnSewH53dIsSjq833tWTyn65LPsr1i6qjTKXi27CCjiNpsaQ+M+hnaq1U1q7ZsS+5qZ
 Ow2/tcSFRtEDd9XYD9e6TgjO2b2mGB0=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0d328e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=_8wECAZwgADUEBZABUwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032



Am 27.11.26 um 16:04 schrieb Claudio Imbrenda:
> In case all of the following apply at the same time:
> 
> * a higher priority GISA interrupt is pending
> * a lower priority classic interrupt is also pending
> * the pending interrupt queue is full
> 
> then kvm_s390_reinject_io_int() will fail, the classic interrupt is
> dropped and its memory is leaked.
> 
> Fix by checking whether the reinjection of the interrupt succeeded, and
> free it if not. The interrupt is still dropped, but no leak occurs.
> 
> This is not expected to happen during normal guest operation, due to
> the large maximum size of the pending interrupt queue.
> 
> Fixes: 4b35f65e67ee ("KVM: s390: make kvm_s390_get_io_int() aware of GISA")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> ---
>   arch/s390/kvm/s390/interrupt.c | 13 +++++++++++--
>   1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
> index 31a6074feffc..33672f093322 100644
> --- a/arch/s390/kvm/s390/interrupt.c
> +++ b/arch/s390/kvm/s390/interrupt.c
> @@ -1775,8 +1775,17 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
>   	if (tmp_inti) {
>   		tmp_inti->type = KVM_S390_INT_IO(1, 0, 0, 0);
>   		tmp_inti->io.io_int_word = isc_to_int_word(isc);
> -		if (inti)
> -			kvm_s390_reinject_io_int(kvm, inti);
> +		if (inti) {
> +			/*
> +			 * The maximum number of pending interrupts is so
> +			 * high that this is impossible in practice during
> +			 * normal guest operation.
> +			 * Drop the interrupt if the limit was somehow
> +			 * reached anyway, and free it, to avoid a leak.
> +			 */
> +			if (kvm_s390_reinject_io_int(kvm, inti))
> +				kfree(inti);
> +		}

can we do an even better another workaround? make the gisa interrupt lower priority and keep it
queued and inject the classic interrupt instead. something like

                 if (inti && kvm_s390_reinject_io_int(kvm, inti)) {
                         /*
                          * The floating I/O queue is full: deliver the classical
                          * I/O interrupt and leave the adapter interrupt in GISA.
                          */
                         kfree(tmp_inti);
                         gisa_set_ipm_gisc(gi->origin, isc);
                         goto out;
                 }
                 inti = tmp_inti;



This is still a violation, but wrong prio is better then a lost interrupt.

