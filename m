Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384010;
	b=hlXDiWEgQ55qS8QMtSLXViEf8r6VMj4mx28p1bflz/MJHBQsoyEYFYXKr8kbnSWV8ib5
	 pUYCEv3dpbWvL5Ykd7fJLK3wO3I+OWVDDS0LwI7EeLbJVqUQ8JVfXxM95pITUie/qEE1x
	 dPfq+wgvAvrfDVAJz7hO9Vk99kueyy94mhRK6E5N73j54uUr1wGoLinvtOKTludc/3XdR
	 flmgK/QLYkbA5NDiJTgRbkLtJHkMpjXAgvl9M3TDDnQ3zoH6hMB/PYnepTla6QzGzDx6k
	 xtaU2JOF/YjyFDvDKwrn2mXrNjwa/X35kMJcWw8S++JMdgaJMEHbMED5lkfZiFP8uow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384010;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ikxOcZC8ku0lyUsOsKofcKSmqlHk4R6G/ohlMzy4j54=;
	b=iuagwBi2VoOrTrqTnaDURhqgs6f9b6AIO6Up5sDD1BYgOlNZ7COA6v5zOJcLyW5C+wyt
	 +dUVtSQh5kINdrfnuqf/Uz0fbJN+ExhxA5M+WsyUgQDAjtb/3/z1P5gRA9d3gV3FNkrNO
	 IYIrxUyGO1iUj/QazlJLD4pKkF3rsGfVbQSf+6aqz6R25wkDLxsyCjSmVTKgDOhfW/7F9
	 KCbKLgjRBTOQWELyt9fPpVMwETRgNMmoqKhFbItrmIiCBxmeKmbeAlk4WWAd66ghXzUDI
	 J4zULuzITM+Z+rTg9g15LjTnsyOjzmZUBDbuqSchlkHM6+BLhUGMpRhTi3wkNX1MHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jeJapwsG;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F00606A32C;
	Fri,  4 Dec 2026 11:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F00606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jeJapwsG
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45aD1j1278590;
	Fri, 4 Dec 2026 11:33:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ikxOcZ
	C8ku0lyUsOsKofcKSmqlHk4R6G/ohlMzy4j54=; b=jeJapwsGpPR4xU45XMH+C5
	fS+0LHNH0qrTU9WQUwuUfk9b0AD1cYDJBi2up9+XZclX4Wv4lOx6tGeO0H4SrgbF
	smP5fZ/KLm3hEQHtZyew0yB7EX4bYKbO9b0k16gS+9tA7RlUPn06B6iHE1KypySY
	qqaIPMhPExMbshcN+ddqWbyL1ieAkmHNsuw1AwEGcm6aH6rw+8+YexWmgq/PSIov
	iYJkDPKPHkzs8M6PDBzmUDIT5t8WbisxX2X6Ks4pBP8KCRhgWu2d/sO0okUxPSoc
	DWDef9dJKJ28zkNSkGkdBwrwORdY6uM7FC+EeM7xYIzXlJMcwSS/6HSx46aM/hkg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg17x3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:33:26 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJI9D3120296;
	Fri, 4 Dec 2026 11:33:26 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbngghj0a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:33:25 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4BXLrj18415926
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 11:33:21 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BE73B20043;
	Fri,  4 Dec 2026 11:33:21 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 93A8620040;
	Fri,  4 Dec 2026 11:33:21 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 11:33:21 +0000 (GMT)
Message-ID: <d7abbc5f-27f0-4ad4-a48a-4df1914a3bbc@de.ibm.com>
Date: Fri, 4 Dec 2026 12:33:21 +0100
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
Subject: Re: [PATCH v3 01/12] KVM: s390: ucontrol: Do not mask -ENOMEM when
 translating
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, schlameuss@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
 <20261203161527.188235-2-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261203161527.188235-2-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: fHCdbHZOBhdAbxF__oUmnHEYPZOcuHiW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2XKpa30O7Qdh
 nIM0sV8Ykb3NbkupuwLk0l4V96jOapkFHCXCFZDLD23jvcR9LijTqzfe8pizVaa+fapWjJ5CV79
 /gdlBj4iuW+5Cp7Fbapc7qa/8GNPb2w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0DJdbb6n57lN
 hYyZr6EirPKVxnflcIUZP+iU+g0Mdbe47EqXxXFKSJEve0JNmEoJQQ+PZj1kPkx+/N+lTuMNnvk
 A/9ww9J1VC6/zrwP2ItjmoynHQEmkIejWQAeJ8WvN7flCAtAgdcBUq4kblvsA+t8zDqc4LZbPwa
 o1+aE7a2/xb5wWwsHXreo6zcT3BowAyaFvYrzZXlVmLcI46vq8aE4sgVasgInSGKhPnbbpwelxu
 CexhVcyNViD52jaxzpbuBI5X4S+5pie3mRzE8XZKBRLhEQHMA3KOT3KD3QMIsb3d3ssETsB2awA
 B1Ql4tqZ117uBmNGTk18mh+uk6dcP9VFgl0sbZ1JjzKlhp+8x6VamFhYrCiin3HjHxOdI5stTo4
 y35ZbMXMzTPmry3qblkThvFxHHisFKSI8yQh2KZHeNa9e9IvC2FXfAiu/ub+qjfn0Bl0OlH1yED
 QuAN3d8qiSb2oOclIrg==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b12a506 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=fZJDHWzIvm-WTiExvJ8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: fHCdbHZOBhdAbxF__oUmnHEYPZOcuHiW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044



Am 03.12.26 um 17:15 schrieb Claudio Imbrenda:
> Do not mask -ENOMEM or any other error when vcpu_ucontrol_translate()
> is called. In case of failure, return the error without masking it to
> -EREMOTE.
> 
> Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>



> ---
>   arch/s390/kvm/gmap/gmap.c |  5 ++++-
>   arch/s390/kvm/s390/s390.c | 10 ++++++----
>   2 files changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
> index b9d92bef5459..ef1243ad4e54 100644
> --- a/arch/s390/kvm/gmap/gmap.c
> +++ b/arch/s390/kvm/gmap/gmap.c
> @@ -937,7 +937,10 @@ static int gmap_ucas_translate_simple(struct gmap *gmap, gpa_t *gaddr, union crs
>    * This allows ucontrol VMs to use the normal fault resolution path, like
>    * normal VMs.
>    *
> - * Return: %0 in case of success, otherwise %-EREMOTE.
> + * Return:
> + * * %0 in case of success,
> + * * %-ENOMEM if running out of memory,
> + * * otherwise %-EREMOTE.
>    */
>   int gmap_ucas_translate(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, gpa_t *gaddr)
>   {
> diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
> index 9900a1a1c148..4ef7ca960b46 100644
> --- a/arch/s390/kvm/s390/s390.c
> +++ b/arch/s390/kvm/s390/s390.c
> @@ -4309,8 +4309,9 @@ static int kvm_s390_fixup_prefix(struct kvm_vcpu *vcpu)
>   	gfn_t gfn;
>   	int rc;
>   
> -	if (vcpu_ucontrol_translate(vcpu, &gaddr))
> -		return -EREMOTE;
> +	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
> +	if (rc)
> +		return rc;
>   	gfn = gpa_to_gfn(gaddr);
>   
>   	rc = kvm_s390_faultin_gfn_simple(vcpu, NULL, gfn, true);
> @@ -4612,8 +4613,9 @@ static int vcpu_dat_fault_handler(struct kvm_vcpu *vcpu, gpa_t gaddr, bool wr)
>   	};
>   	int rc;
>   
> -	if (vcpu_ucontrol_translate(vcpu, &gaddr))
> -		return -EREMOTE;
> +	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
> +	if (rc)
> +		return rc;
>   	f.gfn = gpa_to_gfn(gaddr);
>   
>   	rc = kvm_s390_faultin_gfn(vcpu, NULL, &f);

