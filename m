Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645022;
	b=XblE2Yu8u5cVaBt9LSEiMEzCbVIqSU5vbg40klFhwZg6GZDxEHEF0BMjagVbefTEjQyK
	 HSWkvXie/U9gaxhUK8HCaXE3rCZ+d0RWYnpV6/P8WOFCCiMdmQXNg75pS927XTHtQHwfU
	 kFS8OniZaNecHagO6urtI1rFdnIzMpyG5VEWLzK8FV3ykytAfTjBpf7WnIK4lOGPxj912
	 ZBO5+G/L77+X9MLU/zZP9CmH1hHSXsFFBqMNezseuh6XfYw81aK/N2XJHN42rCeDaOIuz
	 3seSyD1dittPfs/Dfds/TCnUx8GIDyofBlKub7m+BetYqhDD7cccklpO3k2nnk5lsAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=arlycCwac72SOXbnVYkGEqOdW4Blp/NcviCGiggcBko=;
	b=0QEAe2M8jCVDIVyQmygxIfIb7opMVFQsZW8F3kj82JiyQMRzgt9lwkH5HJuGt7mNs7Fc
	 Aky/9ZXwZ/WtaLhlf5DXuevoF+UMEF+erNY47UPCz7K+O1SoJYtvPXyUmPOxyaQPF7G4I
	 BanbofBYn1GQSTZSuzmpXZteabAUQqXWflgzaq74BDHtaa9Bw/muZkdFdgvZZQ1HyyPEQ
	 dJlaxfzppuGSJOV/F3Q3U1mOVzsf2LIecWpYKtY55kFLVT5FPNgQfHpA1gCkGDruCCsOu
	 RyZ0/u5jyTbs8h7jhzU5nXVjWmXOwT55CNlmRLm2VxCcT6sP0pzLl6P6fI1cdnRV69w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JIwt/3pz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABC2606A31F
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 12:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIwt/3pz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB991F00A07;
	Mon,  7 Dec 2026 12:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645021;
	bh=arlycCwac72SOXbnVYkGEqOdW4Blp/NcviCGiggcBko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JIwt/3pz/i0k2Y1B2b/hSIUKmrEuzoaQsPKgtT2W20rrCbcJmNqZ7e7/cbNw7BUoR
	 c3ZQDjfSAbST8dO7G/pv4yqURu2DJ6PJFdggMgE+bQElTYeLJBvYsEB+nYZsRxnUJY
	 AwCUZnizRN9q+M3802KXZVfp40rGo8yRwDMV+nTNGCDgXEIPeLQ0SO/yVR/00YdfYb
	 4bmUBDIWvKSPfHuo3bzVeIgwf842umiwBonu5Ownzkk+USaFsXpXukXKSM9ZGwggHN
	 jhosRaRxVzKDptNZpkT3GejIk19xji0T8h6zT6aeXoCpN6lj228/xb80P78Sq99G7/
	 osCuTPz5jSkPw==
Message-ID: <sashiko-outbox-253970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] module: drain external refs before freeing a
 failed-init module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207114202.3068-1-mjambigi@linux.ibm.com>
References: <20261207114202.3068-1-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:03:39 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

> When a module's __init makes it externally reachable and a later __init
> step fails, do_init_module() frees the module while callers that entered
> through that interface and called try_module_get() may still be running
> module code. The normal unload path in try_stop_module() refuses to
> proceed while references are held; the init-failure path has no such
> check.
>=20
> Drop the base reference and wait for the remaining ones to be put before
> the GOING teardown and free_module() run, as the unload path does; a
> getter that raced the state change is either counted and waited for, or
> finds a zero count. If references have to be drained, idempotent loads
> of the failed module are released before the wait, so only the loading
> task is delayed.
>=20
> The base reference is dropped with atomic_dec_if_positive(), so a buggy
> [ ... ]
>=20
> The missing check predates the git history, so there is no Fixes: tag.
>=20
> Link: https://lore.kernel.org/linux-modules/85cb4573-32dd-44fd-a034-12372=
a362aa0@linux.ibm.com/
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114202.3068=
-1-mjambigi@linux.ibm.com?part=3D1
