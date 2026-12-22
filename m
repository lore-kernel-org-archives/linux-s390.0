Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925532;
	b=fScdTgWUmIjTV3jHwjgiFvEUA0SLDFOHZVqlASyJc88qDx2Wrh3EJNoIoa4UAEMWO4GZ
	 wDf2E8q4MlQ7CmTao0KDtvmCwzYP+NzW4F4XTt4HhXUScupBwhgpQkJqa3hCjpB4xRcbU
	 i+0wT39v2wPAH5F5USwEL9sau77iL2+Ky7vvQ1zBCH7sgDVS1NWCce33XxptZFKwThDqs
	 6vuzQW3ZA8n4/usG4VivKZfeHHlrBFIdbSZ5BnOKl98RMTkHcVzo7uDA6zpu/sj8zCGEe
	 ZWzvmwKUWQk6wnt3Cgy8/xaK8QU46Yxj3fKHKcqpTrIr2drsdyXtQJjYtr9oGoxX47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+EbfIUpU2LfcIUpXfKFDkPdPfRSa5YxKqn6g8Z49fho=;
	b=D3wMlXaNTwUXU+JQ9LbQplB861tvSw7+KOC82eWl48sc2fjdfWtt9g8rXFHIKCrK5jWQ
	 f6TyyX7BWz3ULt8KHphR4THVOGYFAjNueTx2Np/sk+BGJQ+rhEziu856aoM7/B1VUEkjk
	 s8/eRkxP4NptQrgCMttEb9Bq6JbMM8ByStmbEDotxoBHWnxkH1kSCVAghoVt8zxNpVSn3
	 smHQaWvtJtxTMYOEi0Qw66Vg0sKjBurRExTnfvCl92pyXs188R0VMInwTxOJvXNZt23Hl
	 /pcG65uxXdzwA2AF3jmrDXkefjZDHooPjAJqoJipwTP82pZttchWeVuFQkzs6+Fe/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7VfVJng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEF8606A333
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 07:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7VfVJng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DABD1F000D9;
	Tue, 22 Dec 2026 07:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797925531;
	bh=+EbfIUpU2LfcIUpXfKFDkPdPfRSa5YxKqn6g8Z49fho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7VfVJng6mWXoyk10GuzU+0tVgq4wr0jSULu3wQFTa/LDOwSDcAbCaGsizQD7frtj
	 HdsMwGVTSpJZl7tXw/XewfCjjAJ+coRqGK7Gd/gxQr8HN8P+N4YkNd6+jJjdzg61XG
	 Sj05xLhEIhEoh1zDXELRHFSqZfwwsbh1GiXLXqnuwiZJG2+CPzrIShOQEdRP9J2mlj
	 9Zt+tIgEM5dSgMFgHMj/RivU93kHHANxdPZuyF1YhwOTGq1cOQW0W+GHUdrJR2Acdf
	 UCsnsewxg4okWsRr74KO/yJum8X2CVXiUgvoXA2YEoQXU7+P8RuiAw7nNsG1L3f8yT
	 dxzDTGJ8+sTcQ==
Message-ID: <sashiko-outbox-283932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] s390: Get rid of Makefile.postlink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261222073836.4104818-2-jremus@linux.ibm.com>
References: <20261222073836.4104818-2-jremus@linux.ibm.com>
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
Date: Tue, 22 Dec 2026 07:45:30 +0000

> Port and adapt Ard Biesheuvel's x86 commit e6a03a666995 ("x86: Get rid
> of Makefile.postlink") to s390.  Following is his original commit
> message with minor adjustments for s390:
>=20
> Instead of generating the relocs.S file (needed by the decompressor
> build to construct the KASLR relocation tables) as a vmlinux postlink
> step, which is dubious because it depends on data that is stripped
> from vmlinux before the build completes, generate it from
> vmlinux.unstripped, which has been introduced specifically for this
> purpose [with commit ac4f06789b4f ("kbuild: Create intermediate vmlinux
> build with relocations preserved")].
>=20
> This ensures that each artifact is rebuilt as needed, rather than as a
> side effect of another build rule.
>=20
> This reverts the build rule changes of commit 57216cc985b3 ("s390/build:
> Avoid relocation information in final vmlinux") while retaining its goal
> of stripping relocations from vmlinux, which is now handled by
> vmlinux.unstripped -> vmlinux.
>=20
> Signed-off-by: Jens Remus <jremus@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222073836.4104=
818-2-jremus@linux.ibm.com?part=3D1
