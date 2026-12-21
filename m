Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864108;
	b=algdhMp1wu3UZlyytcmV427ncrrxhE4+prEE3TpIVGMK4dZA3AYJIAL/ljyRIMCZxFqM
	 MncwoNSKdbeehWiQ6QV61GaZqTP2ilShahPKBbn7SR4W+9YsgILufE4qzXAEnyBsd0NHr
	 JDPDF0S3LXLhyPBX5+B9fGBBgXKlCazxcUHivhIEKUYRttp9ZNsLPhL9u+ftSdHdK9yV6
	 5mGbK0Fz7WWSexwuESSdwpWqWf03CCIkCUPyHWchrzdaYUUawYLwn9XZQebl5L0ThV3VP
	 eHJK4QcrcujZvc8xxoKE88aONACLcZ8PttiBLGHtPrqEgeo2VpiAazdcYOZbyR8uDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DekAb9we700iwRL/yOS5BgocDsMtf/hyjOprWhE1tkA=;
	b=eBSkuC6V4NE9UGWAstMrqZ7tQNPyB2qCx41VgGCaNmmBwlBhcyoH2+meQI1zJfj6IVTB
	 DNhtx5ezW/YPqUtWZM0bpddcP3gxXGfmaS6/86oPrTfrZzx6PJc9lnlBzvJnkV4+DSE8x
	 Yalo2bN99Jq5RO/P6zVGBRmMUqfH2EHLANfEaJrdkjdE4BtQKvEakSMR+gqVAbHu9QavP
	 9bPoEwGjDET0/C/8U6Fu4ezEPvQtp7zI+1DHO0+W++Nx2z8BZ6aiPkE5DE3lobI5uuTlj
	 HovW7wTqPeOYNy/aaD5NanMh9dVLB+jjCCYxjfkEafbNCzHvzNvYe4a8m4fLfu4XUaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwnHDU9S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5880E606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 14:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwnHDU9S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E6B11F000E4;
	Mon, 21 Dec 2026 14:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864107;
	bh=DekAb9we700iwRL/yOS5BgocDsMtf/hyjOprWhE1tkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OwnHDU9SAnfllfrOMBOUORlvyLQVI+jyFrN0XdYcIGI1+QqZ6xLEIg0KiNiPPkhgy
	 eRDvoh4EAvf3J9eDSNu2aYCVgeAmMfgzR9DvidQj+P3lktjSig2IgLzckmVg+ik9NH
	 At0LxEfcVobF9f45dy6wMrCSoJ8hTEbI2fZOqjMIXYat1PIvfnr+xMBDLrW06jTl5D
	 c0BiAnNGxl3irn+mxFASp4p662eqXew33bXOQtJAUC7tOUEbeSLH2SqOHoyMnPW3cn
	 fpy2xjKJAKlmXeFcx07WNt+cqdU2O/TcyU86mX6juWM7+1hYUTD7Cpm6YYERgAkTTZ
	 Lj4fcGDZmiZ8Q==
Message-ID: <sashiko-outbox-281818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/7] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221141358.48320-1-jjherne@linux.ibm.com>
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:41:47 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 2, and 5-7: no issues found.
- Patch 3 ("s390/vfio-ap: bound the wait for queue reset verific..."): 1
  potential issue (1 High)
- Patch 4 ("s390/vfio-ap: Hold a private NIB page reference when..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221141358.4832=
0-1-jjherne@linux.ibm.com
