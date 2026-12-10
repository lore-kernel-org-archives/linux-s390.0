Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933661;
	b=5JnuERGC+DknHK4YKTRnTaLvy+GGXvxwfrJHB2UzKtSRum6M9UumNLRRndVXa/Po0jxn
	 2npDdNNxW8LbPnw32LfUIp8s3s48S517NXsnwl8Ok9YzcrkNRni4SMTg8RSdOfj11OAyY
	 ZcNIqZGKetSVx3jwZlITXQaueVPz+jp4gp5Yih4Hsa5Lz49ALoQTB3M3aszF7eSxT924D
	 JmJegKuIsuO4nKxVJaiRtozfOeNYC1qrjridDTCxrn0RkDqfwO7Z476DkRuM/uZNhh6Bi
	 O7BTyX2S+QcxyLPKaN+gRLtJfAiPvda6r0EozUTgKi4xH1nCRXJa34J1cIkXs1yZ6ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3l7N+eQlkOJeTbkrFtpmMqBqy3UvqXzsmKThxI9ycnQ=;
	b=I4zflLHQC3VOWb+0XCXfKE0Gi2am6d6brUdQudJBIa6E4vb/99geuMy7nCB9K3ImKqKJ
	 YX/Vwk8l+eufjaw34ypfvYBv5dfnp3iVca5TKw5aXX2RXVqa+morzVtNlb37Ld6NFfvMd
	 dNutqJWQbpIfu7gQiV7cio1sFkvK4HDi1BuyBmiTQup8cldQaoVcGyfMUuau5GXPjoatN
	 cTNMXH9lX9kbARS7VHSEeH2E2bWPRRNt4lOF0EPlQ2OpegqUKoT/vON4kXXbXvNYBAtic
	 I2NUSdKKzvUCpCYzNtdgkMJKTPP6FnFN4KS8ibFWv6DHCWVQbwCg2qw9CJEw662w07A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cU86Jb5p;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC214606A31A;
	Thu, 10 Dec 2026 20:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC214606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cU86Jb5p
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADU07U1845114;
	Thu, 10 Dec 2026 20:14:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3l7N+e
	QlkOJeTbkrFtpmMqBqy3UvqXzsmKThxI9ycnQ=; b=cU86Jb5pD3t24kY/N1ajqW
	+5QKVFzAN8hnE8UNaV0ERmBLNzqICj1ITNJG6ZbcT0qrLsjrHrT0mISvEnTIfQax
	YVm9bA2kaj2GC4RA2vtXLCridsmHuI4PqnM1it1VN4omGw+mFCnSa4rTFUzqr2a1
	MQxuLvsWqBpnfbdFvYyuN/yJqEyviFYnQ5R0otT6A3UuKHQpb5Mnx34rYihxrjYB
	70eFnZcBLF7nnOog0F8G6eGvHFza8ImCCVcWtZa4xJtaqu6e6jGO1lsCi+zMo+Wb
	YhOheLuCfFKD8vHVeAxCymydMCH2Gh6UWrXtJ+hTcsh+c63prZV8bWYQ0BfoSxdw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r3a56-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 20:14:18 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKA7UQ1052784;
	Thu, 10 Dec 2026 20:14:17 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6ffrm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 20:14:17 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAKEGE730605980
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 20:14:16 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 391CA5805C;
	Thu, 10 Dec 2026 20:14:16 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 20C8B58054;
	Thu, 10 Dec 2026 20:14:14 +0000 (GMT)
Received: from [9.87.148.144] (unknown [9.87.148.144])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 20:14:13 +0000 (GMT)
Message-ID: <b0870cb7-dc0f-44b0-8b7d-3cf15ed615f0@de.ibm.com>
Date: Thu, 10 Dec 2026 21:14:12 +0100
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
Subject: Re: [PATCH v1 1/7] KVM: s390: Fix minor UB issue
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com,
        schlameuss@linux.ibm.com
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-2-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261210165233.277957-2-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: ARbzR7W6eNNQjGvQuVyKakR32PF7wWgf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX6Nzqrbl87BvA
 DTx1CaS9nt+GNLp9oUbdrSMCB6RGVCoIY59VBaXA3IT45Ky1h0W4bT872qa+QCNLotMxlQGY6CI
 yTtzv0nRJYpI+r2otlqKDm/Qt8TXNr5uQk3hQhEkKet3Don3uT4bYmRcgZzHVWVPPXioipmZjEZ
 vtuJs09jkWGHjtipdoLoiyaOafy3oY7Wfksz4xnICyu2bdq1O9Bo7KdlxYPlRRPYllC4019EyBB
 ieVuzy/HOVUxpa8lACL0kzoUnipQtyDPA8OsAK49SxhcG/kQTxPi/6/4uZrv1IiZMPRQ3rNPbVO
 TRDrstyvSTQeLN0z2z27qGma3ygzl7rBLfgbeRmPmOXhk61VjK1avlLUkbxn63eE03z1dPASdNY
 uNMihPOpnPRa8MhXTL6RBa00P8chlk81BSqULJHg1NTrXZpSP93comEPIG6J8kfAuK6gKshAhQp
 uZ41F5Zl1oxSMEZy96Q==
X-Proofpoint-ORIG-GUID: ARbzR7W6eNNQjGvQuVyKakR32PF7wWgf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX1Dg8pDbmAK9j
 jVKx0L26fFOW/2YwHicwL3VhN4KijJKOxSBTnaRX/kzLYfygUcWUUpjKJU28xlDjJ/EpP5kwH1J
 ci4CAPvJDqPz3ZW9onZZI6BkO7WgShI=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1b081a cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=qslfEWQ3ECyJ0D8NkhUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100079



Am 10.12.26 um 17:52 schrieb Claudio Imbrenda:
> Since state->bits is an array of u8, the value gets promoted to
> (signed) int when performing the shift, which might shift things into
> the sign bit, which in turn is UB.
> 
> Fix by casting to unsigned long.
> 
> Fixes: 7b368470e1a4 ("KVM: s390: KVM page table management functions: CMMA")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>

> ---
>   arch/s390/kvm/gmap/dat.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
> index 02bc874d004f..c3cef509a7dc 100644
> --- a/arch/s390/kvm/gmap/dat.c
> +++ b/arch/s390/kvm/gmap/dat.c
> @@ -1279,7 +1279,7 @@ static long __dat_set_cmma_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct da
>   	struct dat_set_cmma_state *state = walk->priv;
>   	union pgste pgste, tmp;
>   
> -	tmp.val = (state->bits[gfn - walk->start] << 24) & state->mask;
> +	tmp.val = ((unsigned long)state->bits[gfn - walk->start] << 24) & state->mask;
>   
>   	pgste = pgste_get_lock(ptep);
>   	pgste.usage = tmp.usage;

