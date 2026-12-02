Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248707;
	b=ltfDPb9UIprzMK/9lYAQaTzuSphzqqZ1o+Lfd0eT5Z48g8tsy4pGEPO9G+rvKkuJMB4F
	 CwpbpcnTOcsXiEVtwvOMbIE8nx26nZwb2wAu5b23w9Se7bHs3IsE/HyDSs0Kj5zn2tcep
	 GrGSMjHHTgfUyT/zchxvo2rc2+0wmhn7enjj1o8BsK5ZVzB3XZ1VdA6DReg3NRPCDGKOF
	 8FApn9/WnhcrchsPB27yUPJB8QUHif1Wts/n0Nx8DQBiI8q3fhG1CnIor1cvagCKTwaSC
	 +F3e/PITP3eWcqsAfsY6o6AHqkJEIQQPZ3q3BwUlAfHw2mDzpKB0EZDyXgx6xlBHISw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=X9jLnIF35r1fYQc4WMGYvwgX30X/TzNacX/QQDR+Wok=;
	b=CHZIXj6yx/wNThSQw4GgQiCwO98RSO7E5rMwgmAxiSfHt7LRr90JO3n1rSIez52x6g6X
	 JkefON/Af5FoQru9/PjrfTyHp6/PVXYjwHYAkW7l0WmAZoQc3tF17ThklehHvj6X7jFB/
	 b3NhgNiY/qGQSEHR1Q8ha75PUlTiNBUJLh9HbTqZjCANVpq/u6918CDKRYSZKbZMVbHT0
	 xniQxzMmAqVyJVUDlwqOiuxDIzWfZDUvJPrhH3rParbaPTo3RNDbcb5tvbF+npuszO5kF
	 Jnep3FKmAElc13fKEgqmNMLanDFXC8vDqk7UPlS45aWgwEs4TZerz8fcg4Gcyy5ijBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDYrrBTS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DD7606A322
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 21:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDYrrBTS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B671F00897;
	Wed,  2 Dec 2026 21:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248706;
	bh=X9jLnIF35r1fYQc4WMGYvwgX30X/TzNacX/QQDR+Wok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dDYrrBTS6HdttYhLx6Cjkx6/PViAqgaCC399TdBS/xNX+zS960Pjy4mJa+Iv3aALl
	 xqmsq31W35jVIGtH7aKVjF9k/j+HsneFJHH80jiUj10WGNkZLzhLqasMYpa3WDkRFC
	 kGOs+fMJ9kCyJZmirU2lFxdMYkvQJbryQl2qcLNU0kTfsEOJ37coTd+Ssi/BtEg4Tu
	 CDaAvc/JrDIB8OE4MIycT2ZKDZBbkEP/mZ+DolTNB3P03NkOSQhVjDIwhfzS5PUqe1
	 QqONHGGFpreXOZ28qAoQMbwVqGQn6TPlX6bkv/tNXkgBLBZ42McY6shX2cWM9kf/7/
	 iCEPLse/J4Ycg==
Message-ID: <sashiko-outbox-246673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/boot: cleanup dead machine_kexec_reloc.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Braha" <julianbraha@gmail.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261202215523.2183975-1-julianbraha@gmail.com>
References: <20261202215523.2183975-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:58:25 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

> Commit 00cda11d3b2e ("s390: Compile kernel with -fPIC and link with
> -no-pie") removed the only Makefile rule to build
> arch/s390/boot/machine_kexec_reloc.o but missed the
> arch/s390/boot/machine_kexec_reloc.c file.
>=20
> Let's remove this dead code.
>=20
> Signed-off-by: Julian Braha <julianbraha@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202215523.2183=
975-1-julianbraha@gmail.com?part=3D1
