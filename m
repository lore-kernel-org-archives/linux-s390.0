Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824450;
	b=ot/NrPYc7Z9CiaYarUdh5aYXlp8WKVcj6UzGF4p7yAL/CnHBCZUGI3zUQVl4EY6k9Ev2
	 ngAvqwLw2GorR3L5kjg5Yn0jwQXh7fDosEHCXU/SllCZhwUhZYYhkCtT6P6dgJ1nsIdH/
	 uKuOKRhD5/cPR87t09liNUU5PYQHBlbiXe45ZPWPeWBgPwKFpHOuRP16bu/aOpIe2TEYL
	 6Nrt8HDOWBxyE8vN2ZAfHF64NsDmJid1sluqSpHQFetqgystjbzqSPib32G0aKMLdt15P
	 OEcFV/IFMwYSK1oK2/D8Sh7XHF3F7Yeghv/xUKAWJWqvtdh9jPIIV4OL9yY5e9GOAUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PY5XW+CIHX8dY+GlUBzLlsdk6JoZS0yGb8UiVVpT3Jg=;
	b=im+Z2QpOtJgTFY8pr7gHkEGHkygFl678WEuJOlyBa/Lgirq5jakvnOzBZTmTAiu7tiXa
	 PFfBL74B3ghex7yRx3XztEUDZI9UElMfb+SxzZPAPb9NVNFHFadj/lI0iDlB4jHBK//wN
	 3qVx1ep0Y1hlZAOELwUVEc3T0fvVcDCmTuRJZsyds0XS5cujFyTaneYOnpFiU2F/5b1en
	 ZxF0USYus7UWqV34WPpiJGphyu8dwHYypKgq8os0tTQAVDiB8mH/CptnLd/rovHGQ2aMX
	 SlitLjZ7BDFL4UXPh17jGgHU9m5fGxgs3ra4IePsGr9OGLZJCpdrxw9B4468krY7YiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeOb4Agp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70D0606A685
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 13:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeOb4Agp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F571F00936;
	Wed,  9 Dec 2026 13:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824450;
	bh=PY5XW+CIHX8dY+GlUBzLlsdk6JoZS0yGb8UiVVpT3Jg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HeOb4AgpVG2hIFWWJtMehM5y6/BNyo6p+pfBxdVFdYvc2QoAjkO382LudHaYlhGh4
	 j3aeSK1bPLz+ML+vN7zAA4duCb0CR5uX13BzAgBBOg0P/TGTzmBXps+4mcw/cIv0LY
	 Al3g9EqeCPTMWRggHpNIQE/Pu/h4iXJh0cyp7iKorpS6KxERt5n7S3h64cGvlr+epw
	 FQnn7RAr0JNaQ6wda92j/SIYNrWaQGYSCk6do8Mmab8JD5Com+nIelsTQE/9qyy8zC
	 IIyDOYA3/s+zdZpxJlORhg9JgaLdlx8/vOQLIOe3KKkgZ1Rm35YjvYg+DOjmNPaadW
	 7ckx4TfQ+fyTA==
Message-ID: <sashiko-outbox-258851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] s390/perf: Do not dereference cpum_sf sample
 register
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Borntraeger" <borntraeger@linux.ibm.com>
Cc: linux-s390 <linux-s390@vger.kernel.org>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
In-Reply-To: <20261209134053.231684-1-borntraeger@linux.ibm.com>
References: <20261209134053.231684-1-borntraeger@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 13:54:09 +0000

> Hardware sampling creates a fake pt_regs structure for hardware samples.
> Those samples only contain the PSW and interrupt information, registers
> like r15 are 0. The code does not use the sde_regs->in_guest information
> and, therefore, a host sample at sie_exit is considered a guest sample
> and perf_arch_instruction_pointer uses r15 to find the sie_block, which
> is now a NULL pointer. This will either dereference lowcore memory or
> for debug kernels crash.
>=20
> Reuse the perf_arch_misc_flags() detection logic of hardware samples
> to detect that case.
>=20
> Fixes: 8c069ff4bd60 ("s390/perf: add support for the CPU-Measurement Samp=
ling Facility")
> Reviewed-by: Hendrik Brueckner <brueckner@linux.ibm.com>
> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209134053.2316=
84-1-borntraeger@linux.ibm.com?part=3D1
