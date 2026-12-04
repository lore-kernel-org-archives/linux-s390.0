Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391844;
	b=SSNUj8rHba/CANOwB4kYILbrgTJjoRGVJt5LR1SouV3S/28IFmGNI8/0yJmqtMWgddiv
	 zOVcMH6v0rsxDZrtR2axq6Tm8FyclorZUVWUa6KXzbFsGutcptfA8VxdpEh1CkD39VKkX
	 TEj268Ayo5XwoIoxOTw8/LQwJo70aJ5TU04dK5Ch4p8hIgzAgN0En3wPUnPz9j3AvCHYE
	 hjUifU8F6iIUweNca0zlyoeD4C57475SEgo3Zt1yLpqSskdVvWiw5K2oGdO63zklDX2LH
	 ZJJiYNHVhPIxwqCtGf9y51KWdk3jPtWrwvlY2l0z/xgI4GmQIrVsR/gVV6ea4+m68wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=otMqVT2qh0puGcqiP47vzpr4phNTJi1mhDrPsm4tx3s=;
	b=cVu0VYJ7BamwDUQUU4k7NIMsIteATjUK/Pb+gk9YN6/VRU+5WLMOjuSvbP77KIutXOwe
	 0HRKOx3p3G2WKY1mNqKcnRgV4sfYyoV34hOcMXzJtBkSEVTDnAdiKBYee17TLiKhqX1jK
	 HRbBhPmXkPbbNesn8Xtf/Pw7CBzY+cBE5vidX/HTNETafooU3/H0+MMYLbEGSptRcs0CL
	 Q9m3vC+jggTkVkRlHNJ/etBU/0N6vXC8R7kvjIJ/iNVm++PVgu82T3K8cVoM6U3+SZZkC
	 droONfr59jKWsQAqKQ63hLs6HotkrTj930Xxv8P5cVJd1Ei+DQf32rg+32Bf/ZRGNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Yweu+eNb;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1C2606A680;
	Fri,  4 Dec 2026 13:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1C2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Yweu+eNb
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZC9Y2009618;
	Fri, 4 Dec 2026 13:43:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=otMqVT
	2qh0puGcqiP47vzpr4phNTJi1mhDrPsm4tx3s=; b=Yweu+eNbbgSV8jmzYjBTJH
	C2CaUVCDOEzT67Ce2G7UrLzslmNMOLol8ZAl1WuKgblRUvSiz3iA5xVxUKElfW46
	CrK016BrgDvO121xIqtUSQhNSZVfT9My1aqES1BkrSglCPP01Cq6bPpNOVcgGxoI
	e6sA+5Gi66BA8nG7lgNTbO4Mwl4laktKIKAoEjQKwTTkd0I+gU2O9Ri3rDIjZXCt
	Ufpflq7AtX3cY6uhIa5tIPypRXwKfj70ocLywyB0Lblor3QZKVx5VLM3xTdcm5WS
	/z1pUNJ9sPcz0OLk0pLJOOBn7UoIdrsILhohVO1WAgii6juTGN8f4FJ8CIbGbRJw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqget364-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 13:43:59 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJWq53436163;
	Fri, 4 Dec 2026 13:43:58 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa6asu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 13:43:58 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4DhsRC28180996
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 13:43:54 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F2A4D2004B;
	Fri,  4 Dec 2026 13:43:53 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A267620043;
	Fri,  4 Dec 2026 13:43:53 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 13:43:53 +0000 (GMT)
Message-ID: <3cf3a29d-fc1f-41ac-b44b-d724a54e513b@de.ibm.com>
Date: Fri, 4 Dec 2026 14:43:53 +0100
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
Subject: Re: [PATCH v3 08/12] KVM: s390: Fix *_test_and_clear_softdirty()
 functions
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, schlameuss@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
 <20261203161527.188235-9-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261203161527.188235-9-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NCBTYWx0ZWRfX2f9EEuvkTRKe
 DlhAWFH1mVtSp4sS0+pqueyvkHezOE+pN6z1W3FHRHqiGucmIvbpcBFMf9WYcG2ZVKH7rrlMiq5
 ISgseQ+qe0SjAsEiQwQ9fE9TuJY3Yl+lDOfCTvRBDUBVf8Gv3V5xVTRDavtjrK938QnBlA0LYVH
 Y9HB9CNHZW73DsggHBhHG6IBuEYDJqWqsFLMzMqQHnliej98Cs9xiMQikE8RU5M1R0hlCzh2u0r
 8MzwjFkiRg3niOs808HEQ+FUDV89Me+sx17muXzjAHjUWVnjCTzG9ld2P0L93IKjpVTeU4o8vNd
 vWrmWSJ9wRZLwSePbrLcrejvEAwOGxJXvg2uxywdpCcAOEMw0aXWI9QyNAJab+g+GYQnVM5HeXo
 tDSdK2yX27OBuvZDEso5BCxp4bojpQMZNALYN+eDh8L2GiJiuN0lXSti6Qnb02uh8j3KBuNc0Ys
 hIERPCrYHR/2P5pnWlA==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12c39f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=0RVjXFGDo1A-DD_B5Z8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Px0KibfRsasP7QRtokw-0D1C6ZCKWJl8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NCBTYWx0ZWRfX5vauWGq/a7mJ
 d0FJS0dY/TU9nrHpWV8PFyV/VP0S3sb3QYYtOyObL3ouKrDldPaMxvYPc19PMwdc1gHJECclNPu
 rodttiCx2NA4pFgwEES6lukKdkwl2i4=
X-Proofpoint-ORIG-GUID: Px0KibfRsasP7QRtokw-0D1C6ZCKWJl8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040054



Am 03.12.26 um 17:15 schrieb Claudio Imbrenda:
> Do not skip non-present entries, as they can be soft-dirty, and need to
> be accounted as such.
> 
> Check for the invalid bit together with the protected bit when
> determining whether to skip an entry.
> 
> Do not set the protected bit if the invalid bit is still set; the
> invalid bit is enough.
> 
> Fixes: a2c17f9270cc ("KVM: s390: New gmap code")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>



> ---
>   arch/s390/kvm/gmap/gmap.c | 16 ++++++++++------
>   1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
> index ca196a474f83..3d381f63e4e8 100644
> --- a/arch/s390/kvm/gmap/gmap.c
> +++ b/arch/s390/kvm/gmap/gmap.c
> @@ -584,8 +584,9 @@ static union pgste __pte_test_and_clear_softdirty(union pte *ptep, union pgste p
>   						  struct gmap *gmap)
>   {
>   	union pte pte = READ_ONCE(*ptep);
> +	bool zero = pgste.zero;
>   
> -	if (!pte.s.pr || (pte.h.p && !pte.s.sd))
> +	if ((pte.h.p || pte.h.i) && !pte.s.sd)
>   		return pgste;
>   
>   	/*
> @@ -593,9 +594,11 @@ static union pgste __pte_test_and_clear_softdirty(union pte *ptep, union pgste p
>   	 * running, do not reset the protection, leave it marked as dirty.
>   	 */
>   	if (!pgste.prefix_notif || gmap_mkold_prefix(gmap, gfn, gfn + 1)) {
> -		pte.h.p = 1;
> +		if (!pte.h.i)
> +			pte.h.p = 1;
>   		pte.s.sd = 0;
>   		pgste = gmap_ptep_xchg(gmap, ptep, pte, pgste, gfn);
> +		pgste.zero = zero;
>   	}
>   
>   	mark_page_dirty(gmap->kvm, gfn);
> @@ -625,9 +628,9 @@ static long _crste_test_and_clear_softdirty(union crste *table, gfn_t gfn, gfn_t
>   		return 1;
>   	do {
>   		crste = READ_ONCE(*table);
> -		if (!crste.h.fc)
> +		if (!crste.h.fc && !crste.h.i)
>   			return 0;
> -		if (crste.h.p && !crste.s.fc1.sd)
> +		if ((crste.h.p || crste.h.i) && !crste.s.fc1.sd)
>   			return 0;
>   
>   		/*
> @@ -635,10 +638,11 @@ static long _crste_test_and_clear_softdirty(union crste *table, gfn_t gfn, gfn_t
>   		 * currently running, do not reset the protection, leave it marked as
>   		 * dirty.
>   		 */
> -		if (crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
> +		if (crste.h.fc && crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
>   			break;
>   		new = crste;
> -		new.h.p = 1;
> +		if (!crste.h.i)
> +			new.h.p = 1;
>   		new.s.fc1.sd = 0;
>   	} while (!gmap_crstep_xchg_atomic(gmap, table, crste, new, gfn));
>   

