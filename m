Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996456;
	b=skHO7xz3TwURsSybQt92vjE3yz4m6PfJDkphYHURLbMCwd+uRrb3kN5dG040J2ZAUYZq
	 k8c466So9IlfHAliS9yyJSujDmdE9MTl6MC7otHjCikQVZSdPF4zGdGQItmJ1xiCAW1Ye
	 0IOb4XUHXikVYSoAEXQZsiUNPT0FBY8NWSpVYGp+DPicBUpCv5ABbgR3Z2JjAjWS7dK8J
	 /CodcsssIoRhAdjYYsZoouynK9Qwh73/NavE8H2vorzygi7zsaT20KZtN4k4tkVQjtHa1
	 82WRhOrI4oVn1mZ46weI9jzFt5YwSbxdY+DSZT5748g4RzxkMKLX4ZuvYzMMstnu1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9QZR4PXDwfqiMBtVcNe6XGjlLZ3B9Eg2XpdSAvX6gMA=;
	b=XOFktsfWVrL2ZpqjCo6xGgq6bwsGyL8o8jLFbnfozusHrlmJI94RqedX3wkS/DIOXb4F
	 1bwu9BeA22qt+ojlSsQpkpepYarkWFWaxMj+XLMZNTEO7WqnpAEkwwcPjkax98qFQK9tB
	 Kkpsh/971R+p7jQTCQYPGqzPm7eKpkOx7CKub7WpelGaGtOQHt08iyrwY7Xyny3IcAP9p
	 ELQsYthFnkqhnZOBZm2dICw5dEmeXqMzGpk3pGjPsmlpXXZSDY4ToAaPn//ps2TvhAHa+
	 prnyjWlWgOlwc+cYNFbWEd7+qzzz1rUxg3chn8ko+gVMLJ/MJhDP5y7hsPXr7LjQcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxJRPeey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58328606A31A
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxJRPeey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04FBB1F00A10;
	Fri, 11 Dec 2026 13:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996456;
	bh=9QZR4PXDwfqiMBtVcNe6XGjlLZ3B9Eg2XpdSAvX6gMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lxJRPeeyvFQ0gyaaLl7/6UzOappNwHnbQ/IhVhb4McFNRhlSw2rJIamxjOV/6eufh
	 6JRWD949WZgK+Mm+XalJ/jdDwO+x0uO747y/elEMcJ3e4zXnEh/nhHPwKboAekF8OD
	 qjBi1SgRbTqYxd11U8zlGgYx6RlmM+CJBTnafsSWnqxIWnuEJTtEnjvN/OQQluQy1g
	 5+/iioEDO5ecliLIzRrt5rZtdCsoj9GmbE1JvYQ5kbOHqFCqRAbluALYJWFqj2z8Mk
	 G9g7D8XEB2sMWRJ6uqUJoEeX1MldVq19CLoML82grWX8dZH/l20OXlyP6itS7Ujjv6
	 x2Jt126AXXHRw==
Message-ID: <sashiko-outbox-263539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] s390: Use static call trampolines
 unconditionally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211131643.108858-1-hca@linux.ibm.com>
References: <20261211131643.108858-1-hca@linux.ibm.com>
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
Date: Fri, 11 Dec 2026 13:40:55 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("s390: Use static call trampolines unconditionally"): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211131643.1088=
58-1-hca@linux.ibm.com
