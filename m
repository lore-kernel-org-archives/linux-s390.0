Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129546;
	b=3MO56yYB0V83od9kJEswcBZF0ucRvCUwISQdaukle9aHGlIlHFeOBVqmzW7FgtlVr9u6
	 8WM4GWZckzZpCGdxBYWLHK3RjE9FC73KWQ0VMEsbpgqYIBA2UlB98v/3J5Sza2g1m0S5v
	 BPH4Jd3un57LlP4kxXCtBdF8OWZ7hBHiaaKCvtECfvrwjT0xk+MDrVImNsTNrL3aegkoA
	 PLcARkcGgBRsL87Efw854FthlQRQ2smn2X4j975yf43Jtlft0pMlQ65N95NeBD+DHrrOE
	 c7PUGWTDfULMbfKMt+L5M6JnO5bdJlCiUgna1ucTlGm0sd3p0v+cvv4ecizyzt+UtAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zz1OyMVqpNtXUTst6XUgS43suMsHszTKFFC9J0tBH5c=;
	b=tyrfI65gggb1f7f+yGQbQj3aEHlLvsPAGVoEx+5MNJcxjmqZtIm4WPYwkgZwJDq/5W/o
	 tdPcRh8vBrxVH0a0dQk3oMyaKER0uZt0uSY34S+yD/gBG11hVOc1qQJVIva8gEM9UUCgq
	 f14OY4vvnHtr7OjI/b0D0Ub9Ay4LOhOkcbWaZ1tfpB0wLQue3YCDf5c1VLGjPvSJ/5bmj
	 BeKgL2/ube6gXPyjUzHXD8EdR2zlb8UV/4PlE2cFWAjAngX1kFQzX7z4a+zA5nY6+0VI0
	 372FbKjWUkUcKRswOp7eTWPqma6PVMZT0ak7ZCENF3/Z96ABtwQzOq8ZDo9k306zdgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kZU3EfGI;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBA4606A329;
	Tue,  1 Dec 2026 12:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBA4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kZU3EfGI
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AZ2e84142964;
	Tue, 1 Dec 2026 12:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=zz1OyMVqpNtXUTst6XUgS43suMsHsz
	TKFFC9J0tBH5c=; b=kZU3EfGI8uO570vU1jOweCgj5e9P8qbsPVNQvKUUXWdPRZ
	QjeC2WQJMIAWn8ONRyNDpdi5JsQlcv+Li+P4sdoJFF6LeohZhUzy+ejJXMxc9rEO
	/CZkVwtRL6Dv49YcZJJBrGRqi+rbXyt/muCx1r6GUr1hsLEa5GxkIgh4YkqmOW7x
	aPmbGxKOtI2aIPckffdwzLsMBWOG1O3sn0xiQBuNnS1czkMLBNwzdI6gnrGNpUV0
	Ixov7nZ5qbwT6YqCET7VtYpbnrylfE7J1BKSwm8/hcWGEQM4L0E+uLZL412IxFpc
	GaV/WOinsdOqkMdbv97IJ6kJF7buPVwLAEW5teWA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt4nm7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:52:16 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYOaG717025;
	Tue, 1 Dec 2026 12:52:15 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvh8y9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:52:15 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1CqAsr41353678
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 12:52:10 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BEFEC20043;
	Tue,  1 Dec 2026 12:52:10 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9583220040;
	Tue,  1 Dec 2026 12:52:10 +0000 (GMT)
Received: from osiris (unknown [9.68.29.29])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 12:52:10 +0000 (GMT)
Date: Tue, 1 Dec 2026 13:52:46 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, borntraeger@de.ibm.com,
        frankja@linux.ibm.com, david@kernel.org, nrb@linux.ibm.com,
        schlameuss@linux.ibm.com, gra@linux.ibm.com
Subject: Re: [PATCH v1 03/12] KVM: s390: Introduce gmap_enable_cmm()
Message-ID: <20261201125246.818009-A-seiden@linux.ibm.com>
References: <20261127150411.221072-1-imbrenda@linux.ibm.com>
 <20261127150411.221072-4-imbrenda@linux.ibm.com>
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
In-Reply-To: <20261127150411.221072-4-imbrenda@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: SLKnxJqIkvMJx7VHwnacpOWT-z3k23BL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX3hrRAd/Bmec1
 +DTUpKmFouKCUNC8QxvQw3XcQLBGmR4vRpL95GHfe7E7KUsAgS0WNlKoyD80aohV0dZ/6sUNd3a
 I8ebSErmaa9TZBP+IiUAq/hqaNRSoVi/ND194diimSKFKnlSgpvr/QKrRFAtqa+7osKc9oodheI
 mVMSFfjK4OJrUDZGDAqMZWj6q0j/X/TUlo0ZxKDQmoNatQAMg3DG3aREvTNT6Vfhc0JKPPrhCzh
 rhYVvEJmY4UuXGL+1B5oEaBNf2enpxcsbqEUzpgU75pUhR7MCdpwk9fTS9kyPpy6SncIe+pv1XN
 nSOSNkWyDHbCpaYmq51Cg6f6kvm4yRgiABClbAHW8g1//9mtBnt0cmG+pbE2aJSnxejA+V8DpAo
 hz8nCjtdiLfw6ixuZDa4LuyWO1mKl21loxsdWR6/E9YAb8rk2m/jbCTV8hR3FDiay0j8mr7QIk9
 xunigcBbXGJ+wKZxeWQ==
X-Proofpoint-GUID: SLKnxJqIkvMJx7VHwnacpOWT-z3k23BL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/ED+rn4k8Uss
 lb5AJwZK/eRfuQLdkWcO9uDKH8blq62x+7o8MnF0d5YFwksp0NhTid5YH475HyY8SLFy0TW16BZ
 9qlMNKT/JS4SreEMaDHVFbKaa5o6taQ=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0ec300 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=adC-klQ9gqEMgNjzTuUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On Fri, Nov 27, 2026 at 04:04:02PM +0100, Claudio Imbrenda wrote:
> Introduce gmap_enable_cmm_already_locked() and its locking wrapper
> gmap_enable_cmm() to attempt to allocate all page tables of a running
> guest. This means that all hugepages will be mapped with 4k pages
> regardless of the hpage parameter.
> 
> Existing mappings with large pages will be split.
> 
> If any memory allocation fails, ignore the error and give up. This is
> only a best effort.
> 
> Cc: stable@vger.kernel.org # 7.0+: prerequisite for the next patch
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> ---
>  arch/s390/kvm/gmap/gmap.c | 48 +++++++++++++++++++++++++++++++++++++++
>  arch/s390/kvm/gmap/gmap.h | 14 ++++++++++++
>  2 files changed, 62 insertions(+)
> 
> diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
> index ef1243ad4e54..c7af1ad9f7c1 100644
> --- a/arch/s390/kvm/gmap/gmap.c
> +++ b/arch/s390/kvm/gmap/gmap.c
> @@ -1527,3 +1527,51 @@ struct gmap *gmap_create_shadow(struct kvm_s390_mmu_cache *mc, struct gmap *pare
>  	}
>  	return new;
>  }
> +
> +#if KVM_S390_MANAGES_S390_GUEST
> +/* Bail out for any allocation failure. This is only a best effort to allocate all page tables. */
> +void gmap_enable_cmm_already_locked(struct kvm_s390_mmu_cache *mc, struct gmap *gmap)
> +{

[...]

> +}

Wouldn't it make more sense if you put the function in a region that is
already marked as KVM/s390 only? Like just below ''_gmap_set_cmma_all'
then all cmma functions are at one place and we have fewer regions.

> +#endif /* KVM_S390_MANAGES_S390_GUEST */
> diff --git a/arch/s390/kvm/gmap/gmap.h b/arch/s390/kvm/gmap/gmap.h
> index 8f47f29c89fd..fe96268b6de7 100644
> --- a/arch/s390/kvm/gmap/gmap.h
> +++ b/arch/s390/kvm/gmap/gmap.h
> @@ -102,6 +102,7 @@ void gmap_ucas_unmap(struct gmap *gmap, gfn_t c_gfn, unsigned long count);
>  
>  #if KVM_S390_MANAGES_S390_GUEST
>  int gmap_enable_skeys(struct gmap *gmap);
> +void gmap_enable_cmm_already_locked(struct kvm_s390_mmu_cache *mc, struct gmap *gmap);
>  #endif /* KVM_S390_MANAGES_S390_GUEST */
>  
>  int gmap_pv_destroy_range(struct gmap *gmap, gfn_t start, gfn_t end, bool interruptible);
> @@ -345,4 +346,17 @@ static inline bool gmap_is_shadow_valid(struct gmap *sg, union asce asce, int ed
>  	return sg->guest_asce.val == asce.val && sg->edat_level == edat_level;
>  }
>  
> +#if KVM_S390_MANAGES_S390_GUEST
> +static inline void gmap_enable_cmm(struct kvm_s390_mmu_cache *mc, struct gmap *gmap)
> +{
> +	/* CMMA already enabled, nothing to do */
> +	if (uses_cmm(gmap))
> +		return;
> +
> +	guard(srcu)(&gmap->kvm->srcu);
> +	guard(mutex)(&gmap->kvm->slots_arch_lock);
> +
> +	gmap_enable_cmm_already_locked(mc, gmap);
> +}
> +#endif /* KVM_S390_MANAGES_S390_GUEST */
>  #endif /* ARCH_KVM_GMAP_GMAP_H */

Like above. Both functions might be better placed just below
'gmap_set_cmma_all_clean'

	Steffen

