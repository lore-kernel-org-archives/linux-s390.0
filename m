Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830694;
	b=wI6MicVkY9jiEl1nuOZ9ZIq38h1CvMVZShxewddZzjYayrpG5ul6PYfTQPpRaluTQ2Bd
	 rFiZOq4xSGml5O73rNg9sm4SYc2qILe9A7Fo2T6AgYG++/SUepO3T0Guc3KvTwltHxUag
	 mJQSMglAIZ2/0oxpc/j17rV5Nh/yg+9AZTjcPxzrAgDSxHJCPwIiHpGt6S8eXs+ALJydj
	 5ygtNXPBtnrSvi4vnHqKxQtFl+9xKFsxZ12xeEVHj5xEcYAH8kKDaX1za08CGaFd8uB/O
	 psk//JeZrNn4sCasX54ndo/3L7Q7kR8kPY8d2RkI068Wk0Um2vXr/LmoUteMN3A7g5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uff1jn+wJ1KIPRbJO1LryZcOeEFsihbs71fgN7ML3UI=;
	b=ahvdgPtzxQTWX9zyl9T8eRuzUAfFVB7PonqGRca4WPyGYhgpGxdgp9UkaSTZwKbzLZ5M
	 lOwqzvwdhU7hTdbMCtsDKgIYq4x5Ts70YRMvV4asBVGhQDTYKBiovwgMhxqNMMU/QVhGd
	 qHyE8408e8V9JoODfigtkk8b/LWXumoRat8egaNJnlt3NvRZueIgmDeps56Ll3bPqtuD5
	 5Np2WZ3PqoH5JAY2stMQw0609ni8SpN0JiUZTw3vFtQCzN45yR9URTOzmoYpf/EdxJC1g
	 m9gOIrQw/UQcqsGlQUkjGGLFEyV3FCHC6epBNV73rKK69WC6WO+3x+77FeEKSbqrUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsTLkT6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D846606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 15:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsTLkT6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2CC41F00936;
	Wed,  9 Dec 2026 15:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830693;
	bh=uff1jn+wJ1KIPRbJO1LryZcOeEFsihbs71fgN7ML3UI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bsTLkT6xSksqkaeANu98hgIIVurjpmZ0NUVHs9sCx7Layv12zteCI6lZ8NDvNevAj
	 /N/TUj6VmKhuKJg4y4qsXRyCOOJBCLRU+w9cDKWUljNoOv6lwlsEWNq2Ph0peTRqBH
	 yRcCRMmCPVbofBxpOWiPc/fLqJ69J3dZOGvvM/6Z8CfV5oEdTfBtuZnHkhCORTQour
	 uXP80KU1sHYcjcTL/gDeJsgj/VzanjtxFwbSA51f4wum/JwxSA2gWReHGiIiJifPl7
	 4Epiz4NkZlkNmwMyfvm38iD/GgKjpNuStM0145AedfUoRYj+y/xyfvjIxln0dlHmxF
	 qHgvYRTDnZjFA==
Message-ID: <sashiko-outbox-259070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] s390: Few kprobes fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209152544.2118975-1-svens@linux.ibm.com>
References: <20261209152544.2118975-1-svens@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 15:38:13 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209152544.2118=
975-1-svens@linux.ibm.com
