Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923821;
	b=YnpnTj9p4MW6MYr+fIVgAcCAY6mIxhErcabYi5unpsr8DAwso515Zkm61qnEOQ8SyuPL
	 JQeOn6iEHNQSFBgRNuOHQ3f5n1A4H5juulhYyjQRtao5GgXsVcyEg3/XQe7stuQepvlTj
	 vY8CPekdW7EL1yiLeNO1DsOSQz91C79stRHowKuaT2XM76rGeEu9Vr8dHU4EsyLk/ADbn
	 6NFenMOCnL2hZiXsMVH2tpvVGly83gNGLbN4BscXEKpQOORXL02tpZytS5z4i8prxAttW
	 c1mB4Z0BHpTSP8gL/myFCKJkEKJ1Lxzk5U2wLnL+wA1cZxgriVMyJV0hxjAloY26UJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2GpLV+H3cl8gbmSAysrdSSh4SkCWMisnYN5VPfnKWvY=;
	b=UsPvOJaQd+MO05Xt3QHnOz9ABSwMdFlz4vIvHCZ7+ZdcBeBgysYvVg8k6eAgq3WwYylT
	 OMQTi0B+X9CiJbi2ZbQ729cUhyHoYd/TkpkzEHBxlL9HvbuHmz8hflZO4e8nehxnnC534
	 jtex84SkUWczrZVWqmrMlLDR9esYtRcwRO8O8Q9+asaxyhY6n4JVWU3Q7PpSDZ89F+U9f
	 AmUR+LUy41aB6opHEx71gmsWXepie9QcRSTTH8d6M+3tkECUjOP5/++s5ooZjCKMfa3az
	 bHJua672VxLgePcrshBWmlIdcjlWeyYtcE9Px8dg+kPPBOlnAa2psCSyKS+jKsrcbaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLGOAUzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881DC606A31D;
	Thu, 10 Dec 2026 17:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLGOAUzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCEAF1F00936;
	Thu, 10 Dec 2026 17:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923821;
	bh=2GpLV+H3cl8gbmSAysrdSSh4SkCWMisnYN5VPfnKWvY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SLGOAUztm2tWn6uUbdRQK+3O77Bpak1sD32q/jXCATQrtbtqbSDUvqz4bBckt44Sp
	 vPicPNQCo7IRrvtjk4DUGdZ3/5yT/XekavSM86Djb29y2BvGul4oPa3KP/hVlharNV
	 Htm+VwInoDo7VrQyDaUIYtUkIQOZR03/V2ogxv5gi5sZs7MRP5P1NpNc1z/dWn9Le7
	 V55Qdg4FizgLgpg10quBy14ktiVhmnWawLvbkQs8bGvZr4ecH1RI3X+8JGHLWxz8Ua
	 424ep7e6QTdSmz79XNqTvx1gtTkXV0Z/H0e/8zc51FKrCklxAMzsECDFlOZSKnkFkO
	 o/38Aag690nQw==
Message-ID: <sashiko-outbox-261751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 6/7] KVM: s390: Prevent leak in dat_set_asce_limit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210165233.277957-7-imbrenda@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-7-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:30:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: s390: dat_set_asce_limit() aborts shrink on 2G leaf at
  GFN 0
--

commit e0035b4d275bddbe9356b17b234fcd20592ad8c7
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Prevent leak in dat_set_asce_limit()

This commit changes dat_set_asce_limit() to detach the new top-level
table and recursively free the old DAT tree when shrinking an address
space, and removes the -ENOMEM retry loop from gmap_set_limit().

> diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
> index c3cef509a7dce..9fc5c85eb1092 100644
> --- a/arch/s390/kvm/gmap/dat.c
> +++ b/arch/s390/kvm/gmap/dat.c
> @@ -102,32 +102,66 @@ void dat_free_level(struct crst_table *table, bool =
owns_ptes)

[ ... ]

>  int dat_set_asce_limit(struct kvm_s390_mmu_cache *mc, union asce *asce, =
int newtype)
>  {
>  	struct crst_table *table;
> -	union crste crste;
> =20
> -	while (asce->dt > newtype) {
> +	if (asce->dt > newtype) {
> +		union crste *crstep, *dummy_crstep;
> +		union pte *dummy_ptep;
> +		int rc;
> +
> +		/* get current topmost table; will be recursively freed at the end */
>  		table =3D dereference_asce(*asce);
> -		crste =3D table->crstes[0];
> -		if (crste.h.fc)
> +		/* get the crste pointing to what will become the new topmost table */
> +		rc =3D dat_entry_walk(mc, 0, *asce, DAT_WALK_IGN_HOLES | DAT_WALK_LEAF=
_ALLOC,
> +				    newtype + 1, &crstep, &dummy_ptep);
> +		if (rc)
> +			return rc;
> +		/* if it's a big entry, abort and return success; should not happen */
> +		if (crste_leaf(*crstep))
>  			return 0;

[Severity: Medium]
Can this early return silently skip shrinking asce->dt and leave upper-level
tables allocated when a 2G leaf CRSTE is present at GFN 0?

With kvm.hpage_2g=3D1 and KVM_CAP_S390_HPAGE_2G, userspace can map a 2G
hugetlb memslot at GPA 0, fault it in with no vCPUs via KVM_S390_MEM_OP
(kvm_s390_vm_mem_op_abs() -> kvm_s390_faultin_gfn()), and then call
KVM_S390_VM_MEM_LIMIT_SIZE with a 2G limit.

Because the walk now jumps directly to newtype + 1 (TABLE_TYPE_REGION3) and
returns 0 on crste_leaf(*crstep), asce->dt stays at ASCE_TYPE_REGION1 or
ASCE_TYPE_REGION2 and no upper-level or sibling tables are freed.  The old
while loop at least shrank down to ASCE_TYPE_REGION3 before hitting the lea=
f.

Since s390_kvm_mmu_prepare_memory_region() enforces the limit with
asce_contains_gfn(kvm->arch.gmap->asce, ...), returning 0 without shrinking
allows later memslots beyond 2G (and above 4TB).  Splitting the 2G entry
with DAT_WALK_SPLIT, or returning an error, would avoid silent failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210165233.2779=
57-1-imbrenda@linux.ibm.com?part=3D6
