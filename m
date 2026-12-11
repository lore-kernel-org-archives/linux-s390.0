Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955038;
	b=mJt2jshNbf0CWikoxu8eIyali7YcAQPaj9/ow9zVqqAYzJ706VAWlkfd73Bensvr+jaP
	 jiCyiYSjcnpD60d+ubddcSPe/NRVgL4MiZyruhAxIkX5x3agYhN43CwM+PviekSxHEW4G
	 fps/uEdwH90oB8uQ3QHUyVBoWNjzJ4UYpw4N2dWn7+WTOjlD48L0SQex/FJsFcpwjJr0v
	 vxi+bpcO9JeHrmToBVYzHQuJMBjz9OQcoGoVQ19QPiMs50FVF2pYO5h5YZ1znBy7g07nr
	 TbFqPpnj5hX2FkrcsD0yVBqaJBeX6yjAJqsxiXgh40jKwSd87TW17fTTQ0Me/XTNk9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hf2M70v1g4yPIYTH7o5+4lmfdtD9hQ0X4XiwBQCtvec=;
	b=kqUb3HYCpegLDSKxUahQSNvDlnm4z2UdO6Jqu7C2APeBSBHcPFOd21W2YOGMJsYbtZyf
	 om33REM4tVxz7PZp7wchPjNKR9+ZNq9jQq0Du0uOSt4PjoDX93PzlUSm8ctXtxoUX9vc8
	 OGulpHf669l1I18p9t6TGz9SYbAO5gik7RvHPT7Zna7Y+srWTZwvm7fo8jpUf3bwn7zqP
	 q93ndqV4QlWBrrkHaPdXoNl2JnMvS3njSbgP3KvLDzI5QGd7BnFoAQmTsA26eQsC3f3dl
	 tv4awCeABw1rA+iRqkUKLlMJZ+63/LUVP4/R6BT8c23WKwHRo3NAOGzD4Yv63rR7A2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdbEfXSd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BAA606A31A
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 02:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdbEfXSd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 073691F0092B;
	Fri, 11 Dec 2026 02:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796955038;
	bh=Hf2M70v1g4yPIYTH7o5+4lmfdtD9hQ0X4XiwBQCtvec=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WdbEfXSdPmZ3v8lPT2i1ibu09t0HSUNkEvo5X27aUHnwAzmCMZhj0W31T3x6lPko7
	 JCcxiAwn2TZpLIlI87LTQmuxBMxEIJt3FHt/58kkj8/YrfrQDmK1sJgi41RHAPRFMr
	 eeYJbnYgCa/Z+oTwiXcAZrXNcChIeWyatA4jD4uBpJE8H9Gg66s6sXDIaDPK1wlW3O
	 Ql5CrFoyEQ/e//vtIwkndackAmVuzH3n2sXaL7WVNwzl2pRfJVcZI7n+k2klAOa6cP
	 V9p37S8uqQsnphwMau8aUuWCkl4Reb2I580qVGPDQt3sEQfvLeckTDDFzXtmWOXauW
	 nHe3Ayz5oAkkQ==
Message-ID: <sashiko-outbox-262343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] rethook: link the node before replacing the
 return address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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
Date: Fri, 11 Dec 2026 02:10:37 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015502.5508=
4-1-evanfengff@gmail.com
