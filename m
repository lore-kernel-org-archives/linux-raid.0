Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962410;
	b=Z6PLkw8edOza/UeH2zHHGRuqs5HszlPiMf48wSQSU0J7HjpcTuWHw6z06CVPr8BLVkeo
	 Y8a5pkXu5z/em19ai2SM/2nzxeQKRb6OYY3RXr7C2eUN9d56aIy93hdDACrN70RLwzHOs
	 tboJhCHqULSYZ/Hv0xieapmpfdbtx+q7CmwIQKPX42jSV3PTQRBvDn/tSbeUAW+7TKpzC
	 8RRToQ6BkYKnGmYH4d9HmSXNXG2xb/HlLk605rE1JuCp+wDA5fdFCrjBfo19TwJM6ALs1
	 c+ElXhb2PG2NMGYLvqfHDLRlTjQ3+MXGeosQ+WNGD1mkerkMUQB4YvbxyqE2nzW8DcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Uu4l1c6ZqPbFJPvNnOdExTsSASDN75+YB4s3pIqasz8=;
	b=toQNETPd1VGcnmE7+lJbNIi6FPaxRJqsToNmqtjVgGcgQsytY8EgtNmYU9o7lNKatVJd
	 VplH4wtx5i0Y0oRwENHbM8dBJx9y8ty4YPiv1KJrMpoIIGKdG+gA41uHCXg9gbHmwNt3i
	 TWefHLxQ/um571FsXQUlAu6DoinTOJSDUSIAdRw98R00mN8QGzwZb1htEawlSO/Dr+q2s
	 ZgCGXf7yCESbvMTJBfdvmZAwkN7wFC7sh7T7OpC0jmgxFLAq957bdfReDqaakGcCe0f1f
	 XNiJybYkgnV9SlLsX5BJ1YP3YgiUn1dHE6CAnDWxKiEFIIxhGMbEA+/B2gzFsysp/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2MDXRaw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2A2606A68C;
	Tue, 22 Dec 2026 18:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2MDXRaw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D7A1F000E4;
	Tue, 22 Dec 2026 18:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962410;
	bh=Uu4l1c6ZqPbFJPvNnOdExTsSASDN75+YB4s3pIqasz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T2MDXRawKbOOAM1RnQG1sFKr9APpzTRTHfrczs0nH4GTv7FXoav8610jV59DQ0fG/
	 O1hMJKRL4xBcsl+fOD0LxrGW1XNrGLHIfLe34Ikm0R/HnygHC8ltnvrAVubaIkbbmY
	 mzAE/vf09fLh4SpS0prE6rfhD4OZ3LUN4l/etMZk5f3Xws4DTc3edufLJa/zTlE2eF
	 Fpt2CBtn2jrwuy1zwaAZDyn57zGoiAl7hc6SKI6pObnX0wrnWAdl//AKanAKnTsDTW
	 GQRriuQNsycZhlG+7YRD7xwCxCNxq1i+hmx6BL66zSh+4hbGCr5llocWZ4VnNl8Ncb
	 4wQ0bogtMR9FQ==
From: Sasha Levin <sashal@kernel.org>
To: Yunye Zhao <yunye.zhao@linux.alibaba.com>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	linux-raid@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	Greg KH <gregkh@linuxfoundation.org>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.6.y v2 00/19] md/dm-raid: fix reshape/suspend regressions
Date: Tue, 22 Dec 2026 12:59:51 -0500
Message-ID: <2026-12-22-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221091931.56135-1-yunye.zhao@linux.alibaba.com>
References: <20261221091931.56135-1-yunye.zhao@linux.alibaba.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 09:19:31AM +0000, Yunye Zhao wrote:
> For 01/19, would you take A (closer to upstream, but 50+ patches) or B
> (adds one stable-only patch)? I'll send v3 once we pick.

I don't have a preference between the two. Either way the 6.6 series
needs an ack from an md maintainer (Yu Kuai or Xiao Ni), so the approach
they are willing to ack is the one to take. Could you get their view
before you build v3?

-- 
Thanks,
Sasha
