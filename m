Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379800;
	b=LQDV3jfhCpsZihV4l8EsiE8Q2T/8tbbwkWw3ScB5WMvNsOFdtQtwj3gigXVG+0Bga8tC
	 kC62ha5QVISlbUCP1QjZuxdCPVS5N70m5oQUDZ63QJU5p4pDmmaPTxbwhrXVa8omt1kyi
	 p9sOO4fsmFSXPtZIA2UK+XNkYcvV58mbzaYVMcEAjXK1l64bLEOKfPJxDkq4lXgz4lgop
	 lgssRXR/QYL/DgElHVsAgcPGKu37eB1bCGrRc1FLWNadwTMsfoGQSeiWD9m9kvJYWyqGa
	 bxu8zdymbk2bON5/0nsSwHfs3I042AyS7HOogHiN/7FKw0CRMwbZIFK6lz+L8ZU2EHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VAVLTkM1bRhArfHaBDCHwtWuOEyycYPSzIXtwY25400=;
	b=nYe9qi5oRTVg0l19J8poNy1eyw4e/LI0nodpwV/LkAb5Cx13KOE9UT2oMU8mQD3l/Sja
	 gWXI3F0LiwORCUi9i9Lo77H1yEDm/DD2mwEmy6G72AD8liMg1KQ7DeON+Z0T6mO0qjOdr
	 D2IYrQtVpf5zirIUaLcYkawxO4xonZS/n6zjSnveIy+Nnv5hCEw+1mNAdabIH9iSCvoEK
	 jziVwj2QsQVKCGWJ04UApd6uwGPbEIDMa8DsTVWCu0Ii+Eu1H6Gz9Go1bkx2aP6NDtspH
	 iOtL7XtUGK+CaJbJoW95zwwLrjyQ4UQjTRfjzFdYcF5eflHy4ysNr2LrITKxaKlv4rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DY2xOxxs;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23D3606A322;
	Fri,  4 Dec 2026 10:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23D3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DY2xOxxs
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Z2B51276604;
	Fri, 4 Dec 2026 10:23:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=VAVLTk
	M1bRhArfHaBDCHwtWuOEyycYPSzIXtwY25400=; b=DY2xOxxsYM8by+z/nGo9B0
	AvjrijyVnjkBhYGbcqanz15y9XF0/VWvfqwq0e4M7ZW9UOV53c+VqP9yfANReIu/
	BN164b4JBTfwIejd6rxCLhlS7ffmUOkVveh8hQxg8tMJD9lMLkD5vzo7VUR+gNie
	NdWJswXcUgohBQXhUEsrkzbhYpoTqs3ifRVAO2La+18GIQJzUj6iHRrdz4Na2V1T
	JQ6sRJpjfFkA+H4n+I+fqXomwjrYX7JtVW9EnkeMc3FRwgHXU870NlPO5Gl/xt50
	NDf64PWWPykfxZoW+ve+KyjPbXYiYLcqVXSRDvAaP32gcNQAXhistQI+00TtAL/A
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg0x69-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:23:16 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46LNLh1249842;
	Fri, 4 Dec 2026 10:23:15 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1mtcf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:23:15 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4ANBZA49480046
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 10:23:11 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 74C8C2004D;
	Fri,  4 Dec 2026 10:23:11 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 286792004B;
	Fri,  4 Dec 2026 10:23:11 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 10:23:11 +0000 (GMT)
Message-ID: <6b47036f-9dfd-4fa5-bb31-8b4a42cd938b@de.ibm.com>
Date: Fri, 4 Dec 2026 11:23:10 +0100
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
Subject: Re: [PATCH v3 02/12] KVM: s390: Fix potential leak in
 kvm_s390_get_io_int()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, schlameuss@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
 <20261203161527.188235-3-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261203161527.188235-3-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: k3nD1XXD8cu_WNozB7qfMvMYbREgpIu7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX9iAJdxeea/Up
 F+U42ZEOXJXIEpTIyO4Bal1WGZziahB+snK4fFNjQ6ySwLK9ewOTgetJBa7jsqlzH979trRmm4J
 C66ET08hDrbjanUD3WVDtbvLsi69suo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXzcIQNFrjyRdR
 oWVNJbPRJj3OQO+rN1Hk6ziKstJrmmgfDwLIk/zjS2iwGKz3xFGE/KllwWzYclMB6eoXTvz845C
 F39Bcax2wdEed4F2OLW/48mILM8e8IL7iKM7fVQjbgPLbelJe0rOZbD/MBo21hq+b0eYekZ9t1F
 vhAHUyKwjyT7fadO7z5A38er8onA7GVlUjLHfmvVbf+/piiUFD5VcwqWJ6+MgqNwlbbxveaQF97
 +hBrJcshxlIQ6HqYkiT3cRJg4CQEAGNX6Niy1XlbiZ8kcHa29CjIrvKLwpWi6qYvBcb5I5HxOwE
 yIReEyCG2XHVOTqIFurgiYxi6bo4bkOcl4bymhG+9n3gqGZovcr9T/KjAmI756VHdjP3D9Ikfva
 e3bZOr1t/YyRiBVVmmqC6ASzAzT+naWD8K3A+tqjhTHArTDy5X2zIWUZxONM6a5x76EMad2LA+A
 k0MxIUSADNjpDX/8E6Q==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b129494 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=v5oI1eNY_LOxQC9QEaQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: k3nD1XXD8cu_WNozB7qfMvMYbREgpIu7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040040



Am 03.12.26 um 17:15 schrieb Claudio Imbrenda:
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
> in case of failure, inject the lower priority interrupt and keep the
> higher priority GISA interrupt pending.
> While this is technically a violation of the architecture, it's a
> smaller violation than dropping an interrupt completely.
> 
> This is not expected to happen during normal guest operation, due to
> the large maximum size of the pending interrupt queue.
> 
> Fixes: 4b35f65e67ee ("KVM: s390: make kvm_s390_get_io_int() aware of GISA")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>

> ---
>   arch/s390/kvm/s390/interrupt.c | 17 +++++++++++++++--
>   1 file changed, 15 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
> index 31a6074feffc..8612d2e96205 100644
> --- a/arch/s390/kvm/s390/interrupt.c
> +++ b/arch/s390/kvm/s390/interrupt.c
> @@ -1775,8 +1775,21 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
>   	if (tmp_inti) {
>   		tmp_inti->type = KVM_S390_INT_IO(1, 0, 0, 0);
>   		tmp_inti->io.io_int_word = isc_to_int_word(isc);
> -		if (inti)
> -			kvm_s390_reinject_io_int(kvm, inti);
> +		if (inti && kvm_s390_reinject_io_int(kvm, inti)) {
> +			/*
> +			 * The maximum number of pending interrupts is so
> +			 * high that this is impossible in practice during
> +			 * normal guest operation.
> +			 * If this happens anyway, deliver the lower
> +			 * priority interrupt, instead of discarding it. It
> +			 * is still technically a violation of the
> +			 * architecture, but it's not as bad as dropping an
> +			 * interrupt entirely.
> +			 */
> +			kfree(tmp_inti);
> +			gisa_set_ipm_gisc(gi->origin, isc);
> +			goto out;
> +		}
>   		inti = tmp_inti;
>   	} else
>   		gisa_set_ipm_gisc(gi->origin, isc);

