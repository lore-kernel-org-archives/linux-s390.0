Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439125;
	b=Pk9Iodkw+1Kn05UVFo7OKrX/OSh8bu8FPUL0Olmd2ZdwuDnWJAYtuz4O7PIqmkY8wZKP
	 FCZ1bVJJr6Bh3IbKoSj3p/wmJFgXbk0SgF4DW09ZBUQK+j8FnnbbJBZjea/0CYx7KKrOx
	 +c0Q7HIN8bwjYkEsFbWoQb8e31BRHXYyWHWC9l2VZdBLD4w9dEjVnlpyzDdrQqSZ3q4g/
	 ptK8h2QzKAfLuTlMRCgOyVzULihjSQWXFcckSICtoVvjpSXkIOmDsovHFkA7yNHyZb0Ft
	 IplO5WSiXRvKNdKrh2r3NLLlDTtw6Tn2FbqncYybdG1sb3W/Sm6rxbiLF6+qVGMD8uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rf3ouzI8VdVMYaABAwyfrq+3dPnBxgrAiyH87alX5/w=;
	b=4CEeT+1igjBaG9MsXztxBfF5z3TQUXrxO4bRiLY3/VwiRr/mOINq935LE99A64vLjw6k
	 jAa3wBJcdFKgwfmzHiMU28QK1YMhlRDhkKtzwqrLkr+Cv6UFVgF+qSRwKlRANeHgRaD2V
	 OAE9tBouKIloHVZJM30RGRjy9M32rohNGO9hukuYveXrnh0F55UTrMEmBrHNaa1S7Yi1g
	 XBtaB2FulvOt6QT60z/9FOO3Qj2eTf3wMaLe9leovBYejh/obdiVtE4AAcTNBOQqhe0gP
	 Vn2T3aBMhFUbJu6+zwlUdGpMgxbLMUB2QisFYWRO/d5th7xU7TBgv11aVnZaPqWSLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJzZLNCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3354A606A331
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJzZLNCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804361F01570;
	Wed, 16 Dec 2026 16:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439124;
	bh=rf3ouzI8VdVMYaABAwyfrq+3dPnBxgrAiyH87alX5/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJzZLNCOAYbFTbNk2NdHxsi5y3IywmI9qPY1US3+0GPiWrmzogPva3iojEIIp1g/P
	 f2WwZIJL0Me0nSY3yg8mfY0CWoWthajHpwG55tBCp7tOVLBCvHKj7G8TlsSsBlgBCr
	 yRdH/7BhsdEduAsnwlAur+Ecmufs32t7GKZaFzqGRsV5H9Jx0wlZiwdhj727WrJqMs
	 bGl9u7wTzh8IdnBW2X1bYEQHGD/us20jk60yKPsJTzRqZDZcY3C1UEn/dsez7QozKb
	 wrdH0r9o89TAVGllAH/kHZshsLiIl/c/iFL7acH6zI0u0rNSs+pUJMJqrRB51g9P7t
	 NYm+wosLAtTIA==
Message-ID: <sashiko-outbox-273492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] s390/dasd: Fix memory leak in FBA driver
 initialization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Haberland" <sth@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216163444.1812752-6-sth@linux.ibm.com>
References: <20261216163444.1812752-1-sth@linux.ibm.com>
 <20261216163444.1812752-6-sth@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 16:38:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/dasd: missing Fixes trailer for dasd_fba_init() memory leak
  fix
--

commit 6e8b947395afd5299dbd78efe3e5acfb2dd9c5f6
Author: Volkan Unal <vunal@linux.ibm.com>

> s390/dasd: Fix memory leak in FBA driver initialization
>
> Fix memory leak in dasd_fba_init() where the allocated zero page
> is not freed if ccw_driver_register() fails.
>
> Reviewed-by: Jan H=C3=B6ppner <hoeppner@linux.ibm.com>
> Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
> Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
> Signed-off-by: Stefan Haberland <sth@linux.ibm.com>

[Severity: Low]
This fixes the dasd_fba_zero_page leak introduced when the allocation was
added to dasd_fba_init().  Should this include:

  Fixes: 709192d531e5 ("s390/dasd: Fix zero write for FBA devices")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216163444.1812=
752-1-sth@linux.ibm.com?part=3D5
