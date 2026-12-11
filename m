Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001560;
	b=wsdHH/58+NNF7XozpRjc4/ZL6Wybyyp7gqjwBpgAXB+8GtcAA9zwZuv6bxTdJ7IpC2IK
	 qj6God3IkE1QAnpu53Kt/A2bdrnAPmj1RhRqdQTp/FUP37Xg1E6OX+uLQmcvyHznvVu6d
	 kTtHd0Afg248xN5ejT4RoEqxuFVzaygUmEdyh5EjmTM0OQSB7Yr57WyctGi+R1WPRUyYq
	 YbWHlrfrePGyQVFGF76U8W7gCygT7vmyMTahuBfLa8Zv+5DttVf0hJTkAOsu0T0iXbQQa
	 TeXg7cSG1EMjJnOAzhhPanR3atHh7oRx0LkkhEdtJo2pBT/1keHC1HuAp6+NTdfUzvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OgLVXow2K8CgRJsj3/NvSJYqA7LHiAVZ0DrnLg2O9hA=;
	b=VQgl3QEqAII6+wkp7OG1ahrn9uk6JU4UDgjWjSxpjAUy7IoHS8ldrrbaprBXFNCHDwGV
	 RKkz+pzvVkuwGMFS7s9YaxjudXoGC+H0Q9q2dr4jbr1mb+jW/kqrXtik0WkTIow+xF1VO
	 2bCkmPoULUhVIr+siMpzk97g2PUQB7Ao7N/8wo29knZ/8+SA4ChsmDgcfxfW7E7IlXhWt
	 5Ym5RVFx3rQyngEkcqJhuz7qojlgiW97Fl0Cnph6+L6NwNUTHLVfuyIh9DIwP+3Z9bU+a
	 CUn6T2TRQfQtCcAPZP/rWoizewTDArqD19YijSKGvFBlrRsQQhi99Pgbwg7ASNRteeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htR1lWzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5310E606A31D;
	Fri, 11 Dec 2026 15:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htR1lWzM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909481F01562;
	Fri, 11 Dec 2026 15:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001559;
	bh=OgLVXow2K8CgRJsj3/NvSJYqA7LHiAVZ0DrnLg2O9hA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=htR1lWzMor6OxuNOntEKCafZ3y2aD8Di4yZw7j6CgLQfXIW4atVnZhOyJ6tH9qSxg
	 y0uagjofWkr6DeDDO66HXXFHz/lq7XNDshp3gJqwv9md9gawdx+cTcBXPf6HwrPUC3
	 7sIRi4wqCaJ9cSQ5Xgz3gSM7kBCMp4Eoc1GRwhd5s4cVBHWTWqcCyzlDtiakdUM1vw
	 oI0LiW1w/9s/Xk+aAH58tlmXJdNsT5cRulcWZwR4Iu6V3+YRI2tpXrIRigEnK6q+a7
	 /Z25d4G6xerD00iajmxGoVOum84qaZtKOvu4me886kZp0EY4H+EFtnP2argJr5dyf0
	 kUtHJ3OpLMfOA==
Message-ID: <sashiko-outbox-263776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] KVM: s390: Prevent leak in dat_set_asce_limit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211141911.286908-6-imbrenda@linux.ibm.com>
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
 <20261211141911.286908-6-imbrenda@linux.ibm.com>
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
Date: Fri, 11 Dec 2026 15:05:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: s390: dat_set_asce_limit() aborts shrink on 2G leaf at
  GFN 0
--

commit 5ebe467dd18f51a0fe7ec62d5e2655d9046d25e5
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Prevent leak in dat_set_asce_limit()

This commit changes dat_set_asce_limit() to locate and detach the new
top-level DAT table before recursively freeing the old tree when shrinking
the address space, and removes the -ENOMEM retry loop from
gmap_set_limit().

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
Can this early return on crste_leaf(*crstep) leave asce->dt completely
unshrunk when a 2GB hugepage is mapped at GFN 0?

With KVM_CAP_S390_HPAGE_2G enabled and a 2GB hugetlb memslot at GPA 0,
userspace can fault in GPA 0 via VM-level KVM_S390_MEM_OP before creating
any vCPUs (kvm_s390_vm_mem_op_abs() -> kvm_s390_faultin_gfn() ->
gmap_link()), installing a 2GB leaf CRSTE at TABLE_TYPE_REGION3.

A subsequent KVM_S390_VM_MEM_LIMIT_SIZE call for 2GB (TABLE_TYPE_SEGMENT)
is allowed while kvm->created_vcpus is 0.  Unlike the previous per-level
loop, which at least shrank REGION1/REGION2 down to ASCE_TYPE_REGION3,
walking directly to newtype + 1 returns 0 with zero levels shrunk.

That leaves upper and sibling DAT tables allocated until VM teardown.  It
also breaks limit enforcement: kvm_s390_set_mem_control() does not update
kvm->arch.mem_limit, so s390_kvm_mmu_prepare_memory_region() relies on
asce_contains_gfn() and will accept later memslots beyond 2GB.

Should dat_set_asce_limit() split the 2GB leaf (e.g. with DAT_WALK_SPLIT)
or return an error instead of silently returning 0 without shrinking?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141911.2869=
08-1-imbrenda@linux.ibm.com?part=3D5
