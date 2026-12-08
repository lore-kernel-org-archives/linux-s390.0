Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748927;
	b=EDWow40VhkxlMVG4S9Y8R2XXIqeXbO0djQ2hDWkORXU2LS6PD2bDD1MjWdgenLD7GYoI
	 hjc/IlcSRttNbUkJjC3GajnRSaHAfnYqg9cXY5AOf+TrpmCDYO7Gjcf8DAXTbJdsBxM1K
	 SwDFTxDDeuUh/sD8tOlnu14S4SwwxSQ4QDHqv5IqvO2cbx2LX3rb+yPnWN2y/9uO61cYm
	 5JUn44vUfQcePKoo/vUb0QD3ECHPaSZJXBPKsWqk4c0lZNlPTzvGBqkUKhh27GaUWZQ1z
	 /KiYGODAt20N/UZqBzqfWaUViUJNWZELjXT6daQY4x6GWWjVybKJFTgsLLffkS7LJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vW86pZyTJfjOZuFfXyjlsrMoQ/i82C1mmB5LRKGk5nY=;
	b=1DC7tT5gi2P8ZoT4locivD0gf6pzjjgb5HoM2NAjDAS8/vu9BP7QO7zV59VnAwfzOjr5
	 7o4zS7MfXIlMbZimrBZe5ALS/aj6Zd+naQw7pboOCS6vldgyTaec4Ismph7UO6gggRm/R
	 AkrrOsPehIfynETm9qW/QgG2ss5PbTIkdzajPJznQhJNAxm8tzLs6VOxEaRLP4fJEkG46
	 CQMLmjNbAxW0NZXNMOOqos06MC8hWOmm6asnUL1N0Apn3Qk3MPCLKObGzLhISSTwJFHI8
	 6gM43maFT0YFE0xcWdTEvkys4LhG69k+51hHxIg2n15RioJooAjLfd8RZ8hgEdr1awg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QxFhptNf;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F4B606A32D;
	Tue,  8 Dec 2026 16:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QxFhptNf
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0Fel1154866;
	Tue, 8 Dec 2026 16:55:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=vW86pZyTJfjOZuFfXyjlsrMoQ/i82C
	1mmB5LRKGk5nY=; b=QxFhptNf5dR1qdTGOTzsLRFITTH32KxsKY/NPnhXFbHC1G
	beRYo57O9Jic1j2zB8KEmXekYNdwxwM8v/GGJKp1VUpoged/J81mFaCN7VluopyY
	DdSIoIqqx2cnABn5qJL8yIFrzmx1iB81WPnkMcaI4ZyylU6mLJ1v7+tKuaAfPzSH
	4dyfE3FSDFMaaB/+6ntzdckebmqs+xzbm465U/9ezXgzRCh3Zc4vWjixWTEdfUie
	WCLu5E63HXLcJrD3oLGxbGwv9ieBY9cfHLeShPM2LqkMFWKuFmxwKnG6qDaOKORR
	T6BmONBVewpf4y1WmbGVmBFdgek6dbuRH31RVojw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ubd28-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:55:18 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnNEr113443;
	Tue, 8 Dec 2026 16:55:18 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6h3ub-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:55:18 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8GtHPi32309914
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 16:55:17 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EEF1C58062;
	Tue,  8 Dec 2026 16:55:16 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AE9055805A;
	Tue,  8 Dec 2026 16:55:14 +0000 (GMT)
Received: from osiris (unknown [9.111.59.197])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 16:55:14 +0000 (GMT)
Date: Tue, 8 Dec 2026 17:55:12 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Andrey Ryabinin <ryabinin.a.a@gmail.com>,
        Muhammad Usama Anjum <usama.anjum@arm.com>, linux-s390@vger.kernel.org,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        kasan-dev@googlegroups.com
Subject: Re: [PATCH v8 13/15] s390/mm: Batch PTE updates in lazy MMU mode
Message-ID: <20261208165512.150579Ae5-hca@linux.ibm.com>
References: <cover.1791365932.git.agordeev@linux.ibm.com>
 <277e24d315e55592c367ac0c347d44cac5e429f4.1791365932.git.agordeev@linux.ibm.com>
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
In-Reply-To: <277e24d315e55592c367ac0c347d44cac5e429f4.1791365932.git.agordeev@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX5bIobbiuM/tc
 DRjqr/8CpoOEN5GGsTxIpte3618ptsOBLu13pmFetU+AsgPQK7QgG+LsD+1pwXPKyc1PZ3xcdnQ
 tse729ODd2dyJOlJmZZUUnFHgr4TRWt76twL2rF8AbvFg608lJcm6ahMMrg1PLVriEmM8VgwGOy
 FJ5v5LRzFQkMar7JKNkstyr3HnYVyaiVXlloAA4rRSdsxpNmqu7/OZpMsJE2N6sdoptFJiAWE63
 vrifv4iYefgGK2MysLO4O6gsNMJqcXVPueFY2AxmGo53bdmdRkZwDvPdJAmcGgEyBI1eMuVUlvV
 21aYcfTwqDsmR11f8216Y1QsqxosRzqTJZn9sMH3rc1J6Udmfvzw7Ky4jI7GYb6VXGjiyqY45I0
 vUYaDBIb2/20ix2hwJ8V8mWrEYmyTm+5JJe4DceY9STU3tV0ERczFML51h6/yphXwWHtVoYTwZF
 9PgGtVqBzXix4QFBQFA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b183677 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=1fE-6PpTYtrCv-zK7hUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: e890XoyfA3M60lJUewDidGWdp8u3EDjV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX5OHPxoy5mkqC
 xA7tfJdFYtKrELM4RWfqsiQY/KRBL/GgmZ1q9amRqLu4optP3Qfvcg95exxX4tRuUitGQuZZLmJ
 cyzhqto9SixSZK0BxvykybFXPlrRMGo=
X-Proofpoint-ORIG-GUID: NrYC87xiuIeGUDmyvIkdu8b6hiuACifm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080058

On Wed, Oct 07, 2026 at 01:41:56PM +0200, Alexander Gordeev wrote:
> Make use of the IPTE instruction's "Additional Entries" field to
> invalidate multiple PTEs in one go while in lazy MMU mode. This
> is the mode in which many memory-management system calls (like
> mremap(), mprotect(), etc.) update memory attributes.
...
> Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
> ---
>  arch/s390/Kconfig               |   1 +
>  arch/s390/include/asm/lowcore.h |   3 +-
>  arch/s390/include/asm/pgtable.h | 163 ++++++++++--
>  arch/s390/mm/Makefile           |   2 +-
>  arch/s390/mm/lazy_mmu.c         | 430 ++++++++++++++++++++++++++++++++
>  arch/s390/mm/pgtable.c          |   8 +-
>  6 files changed, 583 insertions(+), 24 deletions(-)
>  create mode 100644 arch/s390/mm/lazy_mmu.c

...

> +static void __ipte_range_set_pte(struct ipte_range *range, hw_pte_t *ptep, pte_t pte)
> +{
> +	unsigned int idx = ptep - range->base_pte;
> +
> +	lockdep_assert_preemption_disabled();
> +	range->cache[idx] = pte;

This should probably also do the clearing of _PAGE_UNUSED, like
__set_pte() is doing. The more i run into this, the more I think we
should remove this conditional clearing from set_pte() again.

> +static int __init lazy_mmu_init(void)
> +{
> +	if (!test_facility(13))
> +		return 0;
> +
> +	return cpuhp_setup_state(CPUHP_BP_PREPARE_DYN, "s390/lazy_mmu:online",
> +				 lazy_mmu_cpu_online, lazy_mmu_cpu_offline);
> +}

This should probably only return negative errnos, and translate a
positive number (registered hotplug number) into zero, like it is done
elsewhere too.

FWIW, I think you can get rid of the local_bh_disable() /
local_bh_enable() pairs with _something_ like this:

diff --git a/arch/s390/mm/lazy_mmu.c b/arch/s390/mm/lazy_mmu.c
index 8c1a62f23736..97a0014f163e 100644
--- a/arch/s390/mm/lazy_mmu.c
+++ b/arch/s390/mm/lazy_mmu.c
@@ -89,9 +89,7 @@ static void enter_ipte_norange(void)
 		return;
 
 	range = get_cpu_var(ipte_range);
-	local_bh_disable();
 	get_lowcore()->lazy_mmu_count++;
-	local_bh_enable();
 }
 
 static void enter_ipte_range(struct mm_struct *mm,
@@ -103,11 +101,9 @@ static void enter_ipte_range(struct mm_struct *mm,
 		return;
 
 	range = get_cpu_var(ipte_range);
-	local_bh_disable();
-	get_lowcore()->lazy_mmu_count++;
 
 	if (mm_is_protected(mm)) {
-		local_bh_enable();
+		get_lowcore()->lazy_mmu_count++;
 		return;
 	}
 
@@ -116,7 +112,12 @@ static void enter_ipte_range(struct mm_struct *mm,
 	range->base_end = end;
 	range->base_pte = pte;
 
-	local_bh_enable();
+	/*
+	 * Interrupts may access PTEs while in lazy mmu mode.
+	 * Fully initialize range before lazy_mmu_count makes it visible.
+	 */
+	barrier();
+	get_lowcore()->lazy_mmu_count++;
 }
 
 static void leave_ipte_range(void)
@@ -132,7 +133,6 @@ static void leave_ipte_range(void)
 
 	lockdep_assert_preemption_disabled();
 	range = this_cpu_read(ipte_range);
-	local_bh_disable();
 
 	if (!range->mm)
 		goto norange;
@@ -163,15 +163,18 @@ static void leave_ipte_range(void)
 	range->end_pte = NULL;
 
 done:
+	/* Make range invisible before invalidating, see enter_ipte_range(). */
+	get_lowcore()->lazy_mmu_count--;
+	barrier();
 	range->mm = NULL;
 	range->base_addr = 0;
 	range->base_end = 0;
 	range->base_pte = NULL;
+	goto out;
 
 norange:
 	get_lowcore()->lazy_mmu_count--;
-	local_bh_enable();
-
+out:
 	put_cpu_var(ipte_range);
 }
 
